from sqlalchemy import select
from sqlalchemy.orm import Session, joinedload

from app.models.profile import Profile
from app.models.nutrition_target import NutritionTarget
from app.schemas.profile import ProfileCreate


def create_profile(db: Session, data: ProfileCreate):
    existing = db.scalar(select(Profile).limit(1))

    if existing:
        raise ValueError("A profile already exists on this device.")

    profile = Profile(
        name=data.name,
        age=data.age,
        height=data.height,
        weight=data.weight,
        activity_level=data.activity_level,
        goal=data.goal,
    )

    profile.nutrition_targets = NutritionTarget(
        calories=data.nutrition_targets.calories,
        protein=data.nutrition_targets.protein,
        carbs=data.nutrition_targets.carbs,
        fat=data.nutrition_targets.fat,
    )

    db.add(profile)
    db.commit()

    return get_current_profile(db)


def get_current_profile(db: Session):
    statement = (
        select(Profile)
        .options(joinedload(Profile.nutrition_targets))
        .limit(1)
    )

    return db.scalars(statement).unique().first()


def update_profile(db: Session, data: ProfileCreate):
    profile = get_current_profile(db)

    if not profile:
        return None

    profile.name = data.name
    profile.age = data.age
    profile.height = data.height
    profile.weight = data.weight
    profile.activity_level = data.activity_level
    profile.goal = data.goal

    profile.nutrition_targets.calories = data.nutrition_targets.calories
    profile.nutrition_targets.protein = data.nutrition_targets.protein
    profile.nutrition_targets.carbs = data.nutrition_targets.carbs
    profile.nutrition_targets.fat = data.nutrition_targets.fat

    db.commit()

    return get_current_profile(db)