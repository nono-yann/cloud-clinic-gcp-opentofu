from fastapi import FastAPI
import os

app = FastAPI(title="Cloud Clinic", version="3.0")

@app.get("/")
def root():
    return {"service": "cloud-clinic", "status": "running"}

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/info")
def info():
    return {
        "environment": os.getenv("APP_ENV", "local"),
        "version": os.getenv("APP_VERSION", "dev"),
        "port": os.getenv("PORT", "8080"),
    }