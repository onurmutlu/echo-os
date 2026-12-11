FROM python:3.11-slim
WORKDIR /app
COPY pyproject.toml README.md ./
COPY src ./src
RUN pip install --no-cache-dir -U pip setuptools wheel
RUN pip install --no-cache-dir -e .
ENV ECHO_DB=/app/echo.db
EXPOSE 8000
# Render (and most PaaS) inject $PORT; fall back to 8000 locally.
CMD ["sh", "-c", "uvicorn echo_os.app:app --host 0.0.0.0 --port ${PORT:-8000}"]
