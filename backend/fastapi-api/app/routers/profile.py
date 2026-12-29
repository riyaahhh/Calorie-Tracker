from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.profile import ProfileCreate, ProfileResponse
from app.services import profile_service

router = APIRouter(
    prefix="/api/profiles",
    tags=["Profile"]
)


@router.post(
    "",
    response_model=ProfileResponse,
    status_code=status.HTTP_201_CREATED
)
def create_profile(
    data: ProfileCreate,
    db: Session = Depends(get_db)
):
    try:
        return profile_service.create_profile(db, data)
    except ValueError as error:
        raise HTTPException(
            status_code=409,
            detail=str(error)
        )


@router.get("/current", response_model=ProfileResponse)
def get_profile(db: Session = Depends(get_db)):
    profile = profile_service.get_current_profile(db)

    if not profile:
        raise HTTPException(
            status_code=404,
            detail="Profile not found."
        )

    return profile


@router.put("/current", response_model=ProfileResponse)
def update_profile(
    data: ProfileCreate,
    db: Session = Depends(get_db)
):
    profile = profile_service.update_profile(db, data)

    if not profile:
        raise HTTPException(
            status_code=404,
            detail="Profile not found."
        )

    return profile