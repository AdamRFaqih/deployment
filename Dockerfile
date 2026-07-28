# Stage 1: Build stage
FROM python:3.10-slim as builder

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2: Runtime stage
FROM python:3.10-slim

WORKDIR /app

RUN groupadd -r agentgroup && useradd -r -g agentgroup agentuser

COPY --from=builder /root/.local /home/agentuser/.local
COPY . /app

ENV PATH=/home/agentuser/.local/bin:$PATH
ENV PYTHONUNBUFFERED=1

RUN chown -R agentuser:agentgroup /app
USER agentuser

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8000/health || exit 1

CMD ["python", "main.py"]
