from fastapi import FastAPI
import os

app = FastAPI()


@app.get("/")
def home():
    return {
        "message": "Docker Learning API",
        "environment": os.getenv("APP_ENV"),
        "version": os.getenv("APP_VERSION")
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }