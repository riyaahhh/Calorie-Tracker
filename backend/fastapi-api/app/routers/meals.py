from datetime import date

from fastapi import APIRouter, Depends, HTTPException, Query, status
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.meal import MealItemCreate, MealItemResponse, MealDayResponse
from app.services import meal_service

router = APIRouter(prefix="/api/meals", tags=["Meals"])


@router.post("/items", response_model=MealItemResponse, status_code=201)
def add_meal_item(
    data: MealItemCreate,
    db: Session = Depends(get_db)
):
    try:
        return meal_service.add_food_to_meal(
            db=db,
            food_id=data.food_id,
            meal_type=data.meal_type,
            quantity_grams=data.quantity_grams,
            meal_date=data.meal_date
        )

    except ValueError as error:
        raise HTTPException(status_code=400, detail=str(error))

    except LookupError as error:
        raise HTTPException(status_code=404, detail=str(error))


@router.get("/daily", response_model=MealDayResponse)
def get_daily_meals(
    meal_date: date = Query(default_factory=date.today),
    db: Session = Depends(get_db)
):
    try:
        return meal_service.get_daily_meals(db, meal_date)

    except ValueError as error:
        raise HTTPException(status_code=404, detail=str(error))


@router.delete("/items/{item_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_meal_item(
    item_id: int,
    db: Session = Depends(get_db)
):
    deleted = meal_service.delete_meal_item(db, item_id)

    if not deleted:
        raise HTTPException(status_code=404, detail="Meal item not found.")

    return None