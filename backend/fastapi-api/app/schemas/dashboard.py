from datetime import date
from pydantic import BaseModel


class MacroProgress(BaseModel):
    consumed: float
    target: int
    remaining: float


class DashboardResponse(BaseModel):
    date: date

    calories_consumed: float
    calorie_target: int
    calories_remaining: float

    protein: MacroProgress
    carbs: MacroProgress
    fat: MacroProgress

    meals: dict