# Como rodar — Portal de Reembolsos corporativos. Problema: colaboradores g

## Backend + frontend juntos

```bash
cd app
pip install -r backend/requirements.txt
uvicorn serve:app --host 127.0.0.1 --port 8000
# abra http://127.0.0.1:8000
```

`serve.py` sobe o backend em `/api` e serve o frontend em `/`.

## Só a API

```bash
cd app/backend
pip install -r requirements.txt
uvicorn main:app --port 8100
```
