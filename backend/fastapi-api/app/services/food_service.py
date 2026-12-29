from sqlalchemy import select
from sqlalchemy.orm import Session

from app.models.food_item import FoodItem
from app.schemas.food import FoodCreate


def search_foods(
    db: Session,
    search: str | None = None,
    category: str | None = None,
    limit: int = 50,
    offset: int = 0
):
    statement = select(FoodItem)

    if search:
        statement = statement.where(
            FoodItem.name.ilike(f"%{search.strip()}%")
        )

    if category:
        statement = statement.where(
            FoodItem.category.ilike(category.strip())
        )

    statement = (
        statement
        .order_by(FoodItem.name.asc())
        .offset(offset)
        .limit(limit)
    )

    return db.scalars(statement).all()


def get_food_by_id(db: Session, food_id: int):
    return db.get(FoodItem, food_id)


def create_custom_food(db: Session, data: FoodCreate):
    existing = db.scalar(
        select(FoodItem).where(
            FoodItem.is_custom.is_(True),
            FoodItem.name.ilike(data.name.strip())
        )
    )

    if existing:
        raise ValueError("A custom food with this name already exists.")

    food = FoodItem(
        name=data.name.strip(),
        category=data.category.strip(),
        calories=data.calories,
        protein=data.protein,
        carbs=data.carbs,
        fat=data.fat,
        is_custom=True
    )

    db.add(food)
    db.commit()
    db.refresh(food)

    return food