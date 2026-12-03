from fastapi import FastAPI

app = FastAPI(title="API do Trabalho Final de DevOps")


@app.get("/")
def mensagem() -> dict[str, str]:
    return {"message": "API do trabalho final de DevOps - v2"}


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}
