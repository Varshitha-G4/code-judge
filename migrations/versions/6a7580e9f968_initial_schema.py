"""initial schema

Revision ID: 6a7580e9f968
Revises: 
Create Date: 2026-12-02 10:55:02.408793

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = '6a7580e9f968'
down_revision: Union[str, Sequence[str], None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    
    op.execute("""
        CREATE TABLE problems (
            id SERIAL PRIMARY KEY,
            title TEXT NOT NULL UNIQUE,
            statement TEXT NOT NULL,
            time_limit_ms INT NOT NULL DEFAULT 2000 CHECK (time_limit_ms > 0),
            memory_mb INT NOT NULL DEFAULT 256 CHECK (memory_mb > 0)
        )
    """)

    op.execute("""
        CREATE TABLE users (
            id SERIAL PRIMARY KEY,
            name TEXT NOT NULL,
            created_at TIMESTAMPTZ NOT NULL DEFAULT now()
        )
    """)

    op.execute("""
        CREATE TABLE test_cases (
            id SERIAL PRIMARY KEY,
            problem_id INTEGER NOT NULL REFERENCES problems(id) ON DELETE CASCADE,
            input TEXT NOT NULL,
            expected_output TEXT NOT NULL,
            is_sample BOOLEAN NOT NULL DEFAULT FALSE
        )
    """)

    op.execute("""
        CREATE TABLE submissions (
            id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
            user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
            problem_id INTEGER NOT NULL REFERENCES problems(id) ON DELETE RESTRICT,
            language TEXT NOT NULL CHECK (language = 'python'),
            code TEXT NOT NULL CHECK (length(code) BETWEEN 1 AND 20000),
            status TEXT NOT NULL DEFAULT 'queued'
                CHECK (status IN ('queued', 'running', 'done', 'error')),
            attempts INTEGER NOT NULL DEFAULT 0 CHECK (attempts >= 0),
            created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
            updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
        )
    """)

    op.execute("""
        CREATE TABLE results (
            id SERIAL PRIMARY KEY,
            submission_id UUID NOT NULL UNIQUE REFERENCES submissions(id) ON DELETE CASCADE,
            verdict TEXT NOT NULL CHECK (verdict IN ('AC', 'WA', 'TLE', 'MLE', 'RE')),
            runtime_ms INTEGER,
            memory_kb INTEGER,
            passed_test_cases INTEGER NOT NULL DEFAULT 0,
            total_test_cases INTEGER NOT NULL DEFAULT 0,
            stdout TEXT,
            stderr TEXT,
            complexity TEXT,
            confidence REAL,
            timings JSONB,
            evaluated_at TIMESTAMPTZ NOT NULL DEFAULT now()
        )
    """)


def downgrade() -> None:
    for table in ["results", "submissions", "test_cases", "users", "problems"]:
        op.execute(f"DROP TABLE {table}")
