from pydantic import BaseModel, ConfigDict, Field


class NutritionTargetInput(BaseModel):
    calories: int = Field(gt=0, le=10000)
    protein: int = Field(ge=0, le=1000)
    carbs: int = Field(ge=0, le=1500)
    fat: int = Field(ge=0, le=1000)


class ProfileCreate(BaseModel):
    name: str = Field(min_length=1, max_length=100)
    age: int = Field(ge=13, le=100)
    height: float = Field(gt=0, le=250)
    weight: float = Field(gt=0, le=300)

    activity_level: str
    goal: str

    nutrition_targets: NutritionTargetInput


class NutritionTargetResponse(NutritionTargetInput):
    model_config = ConfigDict(from_attributes=True)


class ProfileResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: int
    name: str
    age: int
    height: float
    weight: float
    activity_level: str
    goal: str
    nutrition_targets: NutritionTargetResponse