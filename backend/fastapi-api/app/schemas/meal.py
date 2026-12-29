from datetime import date
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field


MealType = Literal["Breakfast", "Lunch", "Dinner", "Snacks"]


class MealItemCreate(BaseModel):
    food_id: int
    meal_type: MealType
    quantity_grams: float = Field(gt=0, le=5000)
    meal_date: date = Field(default_factory=date.today)


class MealItemResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    food_id: int | None
    food_name: str
    quantity_grams: float
    calories: float
    protein: float
    carbs: float
    fat: float


class MealSummary(BaseModel):
    meal_type: MealType
    items: list[MealItemResponse]

    total_calories: float
    total_protein: float
    total_carbs: float
    total_fat: float


class MealDayResponse(BaseModel):
    meal_date: date
    meals: list[MealSummary]

    total_calories: float
    total_protein: float
    total_carbs: float
    total_fat: float