from uuid import UUID
from sqlalchemy import text
from sqlalchemy.orm import Mapped, mapped_column
from app.db import Base

class Submission(Base):
    __tablename__ = "submissions"

    id: Mapped[UUID] = mapped_column(
        primary_key=True, server_default=text("gen_random_uuid()")
    )
    problem_id: Mapped[int]
    language: Mapped[str]
    code: Mapped[str]
    status: Mapped[str] = mapped_column(server_default="queued")