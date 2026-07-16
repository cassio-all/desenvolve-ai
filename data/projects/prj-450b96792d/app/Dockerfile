# Imagem endurecida: base slim, usuário não-root, sem segredos.
FROM python:3.11-slim
RUN useradd -m -u 10001 appuser
WORKDIR /app
COPY backend/ ./backend/
COPY frontend/ ./frontend/
COPY serve.py ./serve.py
RUN pip install --no-cache-dir -r backend/requirements.txt
USER appuser
EXPOSE 8080
CMD ["uvicorn", "serve:app", "--host", "0.0.0.0", "--port", "8080"]
