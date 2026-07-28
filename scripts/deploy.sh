#!/usr/bin/env bash
set -e

ENV=${1:-staging}
echo "==> Deploying Agent Workflow Services to target environment: [${ENV}]"

if [ ! -f .env ]; then
    echo "Error: .env file not found. Copy .env.example to .env and set appropriate values."
    exit 1
fi

echo "==> Pulling latest images and rebuilding service containers..."
docker-compose build --no-cache

echo "==> Restarting container services..."
docker-compose down
docker-compose up -d

echo "==> Deployment completed successfully!"
./scripts/healthcheck.sh
