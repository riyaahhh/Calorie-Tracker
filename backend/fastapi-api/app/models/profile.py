from sqlalchemy import Float, Integer, String
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.database import Base


class Profile(Base):
    __tablename__ = "profiles"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)

    name: Mapped[str] = mapped_column(String(100), nullable=False)
    age: Mapped[int] = mapped_column(Integer, nullable=False)
    height: Mapped[float] = mapped_column(Float, nullable=False)
    weight: Mapped[float] = mapped_column(Float, nullable=False)

    activity_level: Mapped[str] = mapped_column(
        String(50), nullable=False
    )

    goal: Mapped[str] = mapped_column(String(50), nullable=False)

    nutrition_targets: Mapped["NutritionTarget"] = relationship(
        back_populates="profile",
        cascade="all, delete-orphan",
        uselist=False
    )