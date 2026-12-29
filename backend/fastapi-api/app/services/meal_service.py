from datetime import date

from sqlalchemy import select
from sqlalchemy.orm import Session, selectinload

from app.models.profile import Profile
from app.models.food_item import FoodItem
from app.models.meal_log import MealLog, MealLogItem


MEAL_TYPES = ["Breakfast", "Lunch", "Dinner", "Snacks"]


def add_food_to_meal(
    db: Session,
    food_id: int,
    meal_type: str,
    quantity_grams: float,
    meal_date: date
):
    profile = db.scalar(select(Profile).limit(1))

    if not profile:
        raise ValueError("Please create a profile first.")

    food = db.get(FoodItem, food_id)

    if not food:
        raise LookupError("Food not found.")

    statement = select(MealLog).where(
        MealLog.profile_id == profile.id,
        MealLog.meal_date == meal_date,
        MealLog.meal_type == meal_type
    )

    meal_log = db.scalar(statement)

    if not meal_log:
        meal_log = MealLog(
            profile_id=profile.id,
            meal_date=meal_date,
            meal_type=meal_type
        )
        db.add(meal_log)
        db.flush()

    multiplier = quantity_grams / 100

    item = MealLogItem(
        meal_log_id=meal_log.id,
        food_id=food.id,
        food_name=food.name,
        quantity_grams=quantity_grams,
        calories=round(food.calories * multiplier, 2),
        protein=round(food.protein * multiplier, 2),
        carbs=round(food.carbs * multiplier, 2),
        fat=round(food.fat * multiplier, 2)
    )

    db.add(item)
    db.commit()
    db.refresh(item)

    return item


def get_daily_meals(db: Session, meal_date: date):
    profile = db.scalar(select(Profile).limit(1))

    if not profile:
        raise ValueError("Please create a profile first.")

    statement = (
        select(MealLog)
        .options(selectinload(MealLog.items))
        .where(
            MealLog.profile_id == profile.id,
            MealLog.meal_date == meal_date
        )
    )

    logs = db.scalars(statement).all()

    meals = []
    daily_calories = 0
    daily_protein = 0
    daily_carbs = 0
    daily_fat = 0

    for meal_type in MEAL_TYPES:
        log = next(
            (entry for entry in logs if entry.meal_type == meal_type),
            None
        )

        items = log.items if log else []

        calories = round(sum(item.calories for item in items), 2)
        protein = round(sum(item.protein for item in items), 2)
        carbs = round(sum(item.carbs for item in items), 2)
        fat = round(sum(item.fat for item in items), 2)

        meals.append({
            "meal_type": meal_type,
            "items": items,
            "total_calories": calories,
            "total_protein": protein,
            "total_carbs": carbs,
            "total_fat": fat
        })

        daily_calories += calories
        daily_protein += protein
        daily_carbs += carbs
        daily_fat += fat

    return {
        "meal_date": meal_date,
        "meals": meals,
        "total_calories": round(daily_calories, 2),
        "total_protein": round(daily_protein, 2),
        "total_carbs": round(daily_carbs, 2),
        "total_fat": round(daily_fat, 2)
    }


def delete_meal_item(db: Session, item_id: int):
    item = db.get(MealLogItem, item_id)

    if not item:
        return False

    meal_log = item.meal_log

    db.delete(item)
    db.flush()

    if not meal_log.items:
        db.delete(meal_log)

    db.commit()
    return True