# Trabalho Final de DevOps

API em FastAPI com dois endpoints.

| Endpoint | Resposta |
| --- | --- |
| `GET /` | `{"message": "API do trabalho final de DevOps"}` |
| `GET /health` | `{"status": "ok"}` |

## Executar no Windows

Na raiz do projeto, com Python 3.13:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m uvicorn main:app --reload
```

## Rodar os testes

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.\.venv\Scripts\python.exe -m pytest
```

Os testes verificam o código HTTP e o JSON retornado pelas duas rotas.
