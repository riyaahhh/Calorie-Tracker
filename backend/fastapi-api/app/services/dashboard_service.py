from datetime import date

from sqlalchemy import select
from sqlalchemy.orm import Session, selectinload

from app.models.profile import Profile
from app.models.meal_log import MealLog


def get_dashboard(db: Session, dashboard_date: date):

    profile = db.scalar(select(Profile).limit(1))

    if not profile:
        raise ValueError("Please create a profile first.")

    targets = profile.nutrition_targets

    statement = (
        select(MealLog)
        .options(selectinload(MealLog.items))
        .where(
            MealLog.profile_id == profile.id,
            MealLog.meal_date == dashboard_date
        )
    )

    logs = db.scalars(statement).all()

    meal_types = ["Breakfast", "Lunch", "Dinner", "Snacks"]

    meals = {}

    calories = 0
    protein = 0
    carbs = 0
    fat = 0

    for meal_type in meal_types:

        log = next(
            (entry for entry in logs if entry.meal_type == meal_type),
            None
        )

        items = log.items if log else []

        meal_calories = round(sum(item.calories for item in items), 2)
        meal_protein = round(sum(item.protein for item in items), 2)
        meal_carbs = round(sum(item.carbs for item in items), 2)
        meal_fat = round(sum(item.fat for item in items), 2)

        meals[meal_type] = {
            "items": [
                {
                    "id": item.id,
                    "food_id": item.food_id,
                    "food_name": item.food_name,
                    "quantity_grams": item.quantity_grams,
                    "calories": item.calories,
                    "protein": item.protein,
                    "carbs": item.carbs,
                    "fat": item.fat
                }
                for item in items
            ],
            "calories": meal_calories,
            "protein": meal_protein,
            "carbs": meal_carbs,
            "fat": meal_fat
        }

        calories += meal_calories
        protein += meal_protein
        carbs += meal_carbs
        fat += meal_fat

    return {
        "date": dashboard_date,

        "calories_consumed": round(calories, 2),
        "calorie_target": targets.calories,
        "calories_remaining": round(targets.calories - calories, 2),

        "protein": {
            "consumed": round(protein, 2),
            "target": targets.protein,
            "remaining": round(targets.protein - protein, 2)
        },

        "carbs": {
            "consumed": round(carbs, 2),
            "target": targets.carbs,
            "remaining": round(targets.carbs - carbs, 2)
        },

        "fat": {
            "consumed": round(fat, 2),
            "target": targets.fat,
            "remaining": round(targets.fat - fat, 2)
        },

        "meals": meals
    }