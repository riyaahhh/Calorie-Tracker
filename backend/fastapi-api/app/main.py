from contextlib import asynccontextmanager
from fastapi.middleware.cors import CORSMiddleware
from fastapi import FastAPI
from sqlalchemy import text
from app.routers.meals import router as meals_router
from app.core.config import settings
from app.core.database import Base, engine, SessionLocal
from app.models import Profile, NutritionTarget, FoodItem
from app.routers.profile import router as profile_router
from app.routers.foods import router as foods_router
from app.services.food_seed import seed_foods
from app.models import (
    Profile,
    NutritionTarget,
    FoodItem,
    MealLog,
    MealLogItem
)
from app.routers.dashboard import router as dashboard_router
from app.routers.history import router as history_router
from app.routers.food_recognition import router as food_recognition_router
@asynccontextmanager
async def lifespan(app: FastAPI):
    Base.metadata.create_all(bind=engine)

    with SessionLocal() as db:
        seed_foods(db)

    yield


app = FastAPI(
    title=settings.app_name,
    description="Backend API for Calorie Meter",
    version="1.0.0",
    lifespan=lifespan
)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)
app.include_router(profile_router)
app.include_router(foods_router)
app.include_router(meals_router)
app.include_router(dashboard_router)
app.include_router(history_router)
app.include_router(food_recognition_router)
@app.get("/")
def root():
    return {
        "message": "Welcome to Calorie Meter API 💗",
        "status": "running"
    }


@app.get("/health")
def health_check():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))

        return {
            "status": "healthy",
            "database": "connected"
        }

    except Exception:
        return {
            "status": "unhealthy",
            "database": "disconnected"
        }