from datetime import date

from sqlalchemy import Date, ForeignKey, Integer, String, UniqueConstraint
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.database import Base


class MealLog(Base):
    __tablename__ = "meal_logs"

    __table_args__ = (
        UniqueConstraint(
            "profile_id",
            "meal_date",
            "meal_type",
            name="uq_profile_meal_date_type"
        ),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True)

    profile_id: Mapped[int] = mapped_column(
        ForeignKey("profiles.id", ondelete="CASCADE"),
        nullable=False
    )

    meal_date: Mapped[date] = mapped_column(Date, nullable=False)
    meal_type: Mapped[str] = mapped_column(String(20), nullable=False)

    items: Mapped[list["MealLogItem"]] = relationship(
        back_populates="meal_log",
        cascade="all, delete-orphan"
    )


class MealLogItem(Base):
    __tablename__ = "meal_log_items"

    id: Mapped[int] = mapped_column(Integer, primary_key=True)

    meal_log_id: Mapped[int] = mapped_column(
        ForeignKey("meal_logs.id", ondelete="CASCADE"),
        nullable=False
    )

    food_id: Mapped[int | None] = mapped_column(
        ForeignKey("food_items.id", ondelete="SET NULL"),
        nullable=True
    )

    # Snapshot of food details at the time of logging
    food_name: Mapped[str] = mapped_column(String(150), nullable=False)

    quantity_grams: Mapped[float] = mapped_column(nullable=False)
    calories: Mapped[float] = mapped_column(nullable=False)
    protein: Mapped[float] = mapped_column(nullable=False)
    carbs: Mapped[float] = mapped_column(nullable=False)
    fat: Mapped[float] = mapped_column(nullable=False)

    meal_log: Mapped["MealLog"] = relationship(back_populates="items")