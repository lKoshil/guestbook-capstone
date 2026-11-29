from fastapi import FastAPI

from app.config import settings

app = FastAPI(title="Guestbook Capstone")


@app.get("/")
def read_root():
    return {"status": "ok", "env": settings.app_env, "version": "0.2.0"}
