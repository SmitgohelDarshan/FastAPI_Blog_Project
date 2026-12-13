# BUILD STAGE
FROM python:3.15-slim-bookworm AS builder

# Copy the uv binary from the official image
COPY --from=ghcr.io/astral-sh/uv:0.11.6 /uv /uvx /bin/

WORKDIR /app

# uv Docker optimizations
ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=0

# Install dependencies first for better Docker layer caching
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-install-project --no-dev

# Copy application source and install the project
COPY . .
RUN uv sync --locked --no-dev

# PRODUCTION STAGE
FROM python:3.15-slim-bookworm

WORKDIR /app

# Create a non-root user
RUN useradd --create-home appuser

# Copy the application and virtual environment from the builder
COPY --from=builder --chown=appuser:appuser /app /app

ENV PATH="/app/.venv/bin:$PATH" \
    PYTHONUNBUFFERED=1 \
    PORT=8080

USER appuser

EXPOSE 8080

# main.py is at the project root and defines the FastAPI instance named "app"
CMD ["/bin/sh", "-c", "exec fastapi run main.py --host 0.0.0.0 --port \"$PORT\" --proxy-headers --forwarded-allow-ips '*'"]
