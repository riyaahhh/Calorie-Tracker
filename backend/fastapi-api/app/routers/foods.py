from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.food import FoodCreate, FoodResponse
from app.services import food_service

router = APIRouter(prefix="/api/foods", tags=["Foods"])


@router.get("", response_model=list[FoodResponse])
def search_foods(
    search: str | None = None,
    category: str | None = None,
    limit: int = Query(default=50, ge=1, le=100),
    offset: int = Query(default=0, ge=0),
    db: Session = Depends(get_db)
):
    return food_service.search_foods(
        db, search, category, limit, offset
    )


@router.get("/{food_id}", response_model=FoodResponse)
def get_food(food_id: int, db: Session = Depends(get_db)):
    food = food_service.get_food_by_id(db, food_id)

    if not food:
        raise HTTPException(status_code=404, detail="Food not found.")

    return food


@router.post("/custom", response_model=FoodResponse, status_code=201)
def create_custom_food(
    data: FoodCreate,
    db: Session = Depends(get_db)
):
    try:
        return food_service.create_custom_food(db, data)
    except ValueError as error:
        raise HTTPException(status_code=409, detail=str(error))