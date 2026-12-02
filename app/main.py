from fastapi import FastAPI
from app.routers import problems, submissions
app = FastAPI()

app.include_router(submissions.router, prefix="/submissions", tags=["submissions"])
app.include_router(problems.router, prefix="/problems", tags=["problems"])

@app.get("/health")
def health():
    return {"status": "OK!"}


