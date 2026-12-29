from sqlalchemy import select
from sqlalchemy.orm import Session

from app.models.food_item import FoodItem


STARTER_FOODS = [
    # name, category, calories, protein, carbs, fat
    ("Boiled Egg", "Protein", 155, 13, 1.1, 11),
    ("Chicken Breast", "Protein", 165, 31, 0, 3.6),
    ("Paneer", "Dairy", 265, 18.3, 1.2, 20.8),
    ("Tofu", "Protein", 76, 8, 1.9, 4.8),
    ("Milk", "Dairy", 61, 3.2, 4.8, 3.3),
    ("Curd", "Dairy", 61, 3.5, 4.7, 3.3),
    ("Greek Yogurt", "Dairy", 97, 9, 3.9, 5),
    ("Cooked Rice", "Grains", 130, 2.7, 28.2, 0.3),
    ("Roti", "Grains", 297, 10, 55, 3.7),
    ("Oats", "Grains", 389, 16.9, 66.3, 6.9),
    ("Poha", "Grains", 130, 2.5, 25, 2),
    ("Banana", "Fruits", 89, 1.1, 22.8, 0.3),
    ("Apple", "Fruits", 52, 0.3, 13.8, 0.2),
    ("Orange", "Fruits", 47, 0.9, 11.8, 0.1),
    ("Almonds", "Nuts", 579, 21.2, 21.6, 49.9),
    ("Peanuts", "Nuts", 567, 25.8, 16.1, 49.2),
    ("Boiled Potato", "Vegetables", 87, 1.9, 20.1, 0.1),
    ("Broccoli", "Vegetables", 34, 2.8, 6.6, 0.4),
    ("Dal", "Protein", 116, 9, 20, 0.4),
    ("Idli", "Indian Food", 58, 2, 12, 0.4),
    ("Dosa", "Indian Food", 168, 4, 28, 4),
    ("Samosa", "Indian Food", 262, 5, 32, 13),
    ("Peanut Butter", "Protein", 588, 25, 20, 50),
    ("Sweet Potato", "Vegetables", 86, 1.6, 20.1, 0.1),
]


def seed_foods(db: Session):
    for name, category, calories, protein, carbs, fat in STARTER_FOODS:
        existing = db.scalar(
            select(FoodItem).where(
                FoodItem.name == name,
                FoodItem.is_custom.is_(False)
            )
        )

        if existing:
            continue

        db.add(
            FoodItem(
                name=name,
                category=category,
                calories=calories,
                protein=protein,
                carbs=carbs,
                fat=fat,
                is_custom=False
            )
        )

    db.commit()