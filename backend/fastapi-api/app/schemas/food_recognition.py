from pydantic import BaseModel, Field


class RecognizedFood(BaseModel):
    food_name: str
    confidence: float = Field(ge=0, le=1)
    visual_evidence: str


class FoodRecognitionResponse(BaseModel):
    foods: list[RecognizedFood]
    model: str