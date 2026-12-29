from datetime import date
from pydantic import BaseModel


class HistoryDay(BaseModel):
    date: date
    calories: float
    protein: float
    carbs: float
    fat: float


class WeeklyHistoryResponse(BaseModel):
    start_date: date
    end_date: date
    calorie_target: int
    days: list[HistoryDay]


class HistoryMealItem(BaseModel):
    id: int
    food_name: str
    quantity_grams: float
    calories: float
    protein: float
    carbs: float
    fat: float


class HistoryMeal(BaseModel):
    meal_type: str
    calories: float
    protein: float
    carbs: float
    fat: float
    items: list[HistoryMealItem]


class DailyHistoryResponse(BaseModel):
    date: date
    total_calories: float
    total_protein: float
    total_carbs: float
    total_fat: float
    meals: list[HistoryMeal]