from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import select
from sqlalchemy.orm import Session
from app.db import get_db
from app.models import Problem


router = APIRouter()

@router.get("",status_code=202)
def list_problems(db: Session = Depends(get_db)):
    problems = db.scalars(select(Problem).order_by(Problem.id)).all()
    return [{"id": p.id, "title": p.title} for p in problems]

@router.get("/{problem_id}")
def get_problem(problem_id: int, db: Session = Depends(get_db)):
    problem = db.get(Problem, problem_id)
    if problem is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Problem not found",
        )

    sample_tests = [
        {"id": tc.id, "input": tc.input, "expected_output": tc.expected_output}
        for tc in problem.test_cases
        if tc.is_sample
    ]

    return {
        "id": problem.id,
        "title": problem.title,
        "statement": problem.statement,
        "time_limit_ms": problem.time_limit_ms,
        "memory_mb": problem.memory_mb,
        "sample_test_cases": sample_tests,
    }

