from datetime import date

from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.schemas.history import (
    WeeklyHistoryResponse,
    DailyHistoryResponse,
)
from app.services.history_service import (
    get_weekly_history,
    get_daily_history,
)

router = APIRouter(prefix="/api/history", tags=["History"])


@router.get("/weekly", response_model=WeeklyHistoryResponse)
def weekly_history(
    end_date: date | None = Query(default=None),
    db: Session = Depends(get_db),
):
    try:
        return get_weekly_history(db, end_date)
    except ValueError as error:
        raise HTTPException(status_code=404, detail=str(error))


@router.get("/daily", response_model=DailyHistoryResponse)
def daily_history(
    selected_date: date = Query(default_factory=date.today),
    db: Session = Depends(get_db),
):
    try:
        return get_daily_history(db, selected_date)
    except ValueError as error:
        raise HTTPException(status_code=404, detail=str(error))