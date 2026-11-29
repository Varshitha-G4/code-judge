from fastapi import FastAPI, HTTPException, status, Depends
from typing import Literal
from pydantic import BaseModel, Field
from uuid import UUID, uuid4
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session
from app.db import get_db
from app.models import Submission

app = FastAPI()

@app.get("/health")
def health():
    return {"status": "OK!"}

class SubmissionIn(BaseModel):
    problem_id: int = Field(gt=0)
    language: Literal["python"]
    code: str = Field(min_length=1, max_length=20_000)


@app.post("/submissions", status_code=202)
def create_submission(data: SubmissionIn, db: Session = Depends(get_db)):
    submission = Submission(**data.model_dump())
    db.add(submission)
    try:
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=400, detail="Invalid submission")
    return {"id": submission.id, "status": submission.status}

@app.get("/submissions/{submission_id}")
def get_submission(submission_id: UUID, db: Session = Depends(get_db)):
    submission = db.get(Submission, submission_id)
    if submission is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Submission not found",
        )
    return {
        "id": submission.id,
        "problem_id": submission.problem_id,
        "language": submission.language,
        "code": submission.code,
        "status": submission.status,
    }
        

