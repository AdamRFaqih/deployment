# Operations & Deployment Playbook

## Production Operations

### Environment Configuration
Ensure the following variables are securely injected via secret management:
- `OPENROUTER_API_KEY`: API key for LLM Provider.
- `AGENT_MODEL`: Model ID (e.g. `anthropic/claude-3.5-sonnet:beta`).

### Monitoring & Logging
Container logs can be monitored using:
```bash
docker-compose logs -f agent-core
```

### Health Check Endpoint
The service provides a container healthcheck endpoint at `/health` running on port `8000`.

### Recovery & Troubleshooting
If container restarts or memory leaks occur:
1. Run `./scripts/healthcheck.sh`
2. Restart using `./scripts/deploy.sh production`
