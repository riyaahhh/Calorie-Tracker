from datetime import date

from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.dashboard import DashboardResponse
from app.services.dashboard_service import get_dashboard

router = APIRouter(
    prefix="/api/dashboard",
    tags=["Dashboard"]
)


@router.get("", response_model=DashboardResponse)
def dashboard(
    dashboard_date: date = Query(default_factory=date.today),
    db: Session = Depends(get_db)
):
    try:
        return get_dashboard(db, dashboard_date)

    except ValueError as error:
        raise HTTPException(
            status_code=404,
            detail=str(error)
        )