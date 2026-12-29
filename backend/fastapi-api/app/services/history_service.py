from datetime import date, timedelta

from sqlalchemy import select
from sqlalchemy.orm import Session, selectinload

from app.models.profile import Profile
from app.models.meal_log import MealLog


MEAL_TYPES = ["Breakfast", "Lunch", "Dinner", "Snacks"]


def get_weekly_history(db: Session, end_date: date | None = None):
    profile = db.scalar(select(Profile).limit(1))

    if not profile:
        raise ValueError("Profile not found")

    end_date = end_date or date.today()
    start_date = end_date - timedelta(days=6)

    logs = db.scalars(
        select(MealLog)
        .options(selectinload(MealLog.items))
        .where(
            MealLog.profile_id == profile.id,
            MealLog.meal_date >= start_date,
            MealLog.meal_date <= end_date,
        )
    ).all()

    daily_totals = {}

    for log in logs:
        current = daily_totals.setdefault(
            log.meal_date,
            {"calories": 0.0, "protein": 0.0, "carbs": 0.0, "fat": 0.0},
        )

        for item in log.items:
            current["calories"] += item.calories
            current["protein"] += item.protein
            current["carbs"] += item.carbs
            current["fat"] += item.fat

    days = []

    for offset in range(7):
        current_date = start_date + timedelta(days=offset)
        totals = daily_totals.get(
            current_date,
            {"calories": 0.0, "protein": 0.0, "carbs": 0.0, "fat": 0.0},
        )

        days.append({
            "date": current_date,
            **totals,
        })

    return {
        "start_date": start_date,
        "end_date": end_date,
        "calorie_target": profile.nutrition_targets.calories,
        "days": days,
    }


def get_daily_history(db: Session, selected_date: date):
    profile = db.scalar(select(Profile).limit(1))

    if not profile:
        raise ValueError("Profile not found")

    logs = db.scalars(
        select(MealLog)
        .options(selectinload(MealLog.items))
        .where(
            MealLog.profile_id == profile.id,
            MealLog.meal_date == selected_date,
        )
    ).all()

    meals = []
    totals = {
        "calories": 0.0,
        "protein": 0.0,
        "carbs": 0.0,
        "fat": 0.0,
    }

    logs_by_type = {log.meal_type: log for log in logs}

    for meal_type in MEAL_TYPES:
        log = logs_by_type.get(meal_type)

        meal_totals = {
            "calories": 0.0,
            "protein": 0.0,
            "carbs": 0.0,
            "fat": 0.0,
        }

        items = []

        if log:
            for item in log.items:
                item_data = {
                    "id": item.id,
                    "food_name": item.food_name,
                    "quantity_grams": item.quantity_grams,
                    "calories": item.calories,
                    "protein": item.protein,
                    "carbs": item.carbs,
                    "fat": item.fat,
                }

                items.append(item_data)

                for nutrient in meal_totals:
                    meal_totals[nutrient] += getattr(item, nutrient)

        for nutrient in totals:
            totals[nutrient] += meal_totals[nutrient]

        meals.append({
            "meal_type": meal_type,
            **meal_totals,
            "items": items,
        })

    return {
        "date": selected_date,
        "total_calories": totals["calories"],
        "total_protein": totals["protein"],
        "total_carbs": totals["carbs"],
        "total_fat": totals["fat"],
        "meals": meals,
    }