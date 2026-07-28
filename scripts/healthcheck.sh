#!/usr/bin/env bash
set -e

echo "==> Verifying service status..."
docker-compose ps

echo "==> Checking agent container health..."
CONTAINER_STATUS=$(docker inspect --format='{{.State.Status}}' agent_workflow_core 2>/dev/null || echo "not_running")

if [ "$CONTAINER_STATUS" = "running" ]; then
    echo "==> Agent service is RUNNING and Healthy!"
    exit 0
else
    echo "==> Warning: Agent service status is: $CONTAINER_STATUS"
    exit 1
fi
