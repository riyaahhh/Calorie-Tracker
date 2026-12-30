import base64
import json

import httpx

from app.schemas.food_recognition import (
    FoodRecognitionResponse,
    RecognizedFood,
)


OLLAMA_URL = "http://localhost:11434/api/chat"
MODEL_NAME = "qwen3-vl:2b-instruct"

FOOD_RECOGNITION_PROMPT = """
Identify EVERY separate edible food item visible in this photograph.

Return a JSON object with this exact structure:
{
  "foods": [
    {
      "food_name": "string",
      "confidence": 0.0,
      "visual_evidence": "short visual description"
    }
  ]
}

Rules:
1. Identify separate foods, including sauces and condiments.
2. Never combine different foods into one item.
3. Never infer hidden ingredients.
4. Use generic names when exact identification is uncertain.
5. Confidence must be a number between 0 and 1.
6. Do not estimate calories or nutritional values.
7. Do not estimate portion weights.
8. Return an empty foods list if no food is visible.
9. Return JSON only.
"""


async def identify_food(image_bytes: bytes) -> FoodRecognitionResponse:
    encoded_image = base64.b64encode(image_bytes).decode("utf-8")

    payload = {
        "model": MODEL_NAME,
        "messages": [
            {
                "role": "user",
                "content": FOOD_RECOGNITION_PROMPT,
                "images": [encoded_image],
            }
        ],
        "format": "json",
        "stream": False,
        "options": {
            "temperature": 0.1,
        },
    }

    timeout = httpx.Timeout(180.0, connect=10.0)

    async with httpx.AsyncClient(timeout=timeout) as client:
        response = await client.post(OLLAMA_URL, json=payload)
        response.raise_for_status()

    result = response.json()
    content = result["message"]["content"]

    parsed = json.loads(content)

    foods = [
        RecognizedFood.model_validate(food)
        for food in parsed.get("foods", [])
    ]

    return FoodRecognitionResponse(
        foods=foods,
        model=MODEL_NAME,
    )