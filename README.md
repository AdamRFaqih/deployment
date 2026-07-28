# Deployment Infrastructure & Documentation

This repository provides containerized deployment configurations, orchestration manifests, infrastructure-as-code, and technical architecture documentation for deploying the Agent Workflow engine into staging and production environments.

## Features

- **Containerization**: Optimized multi-stage `Dockerfile` running secure, unprivileged agent execution environments.
- **Orchestration**: `docker-compose.yml` defining multi-container service stacks (Agent API, Evaluation Engine, Redis cache).
- **CI/CD Pipelines**: GitHub Actions workflows for automated linting, testing, docker build, and deployment.
- **Automated Deployment Scripts**: Bash helpers for zero-downtime deployment and cluster health checks.
- **System Documentation**: Comprehensive architecture diagrams, operational guides, and threat models.

## Repository Structure

```text
deployment/
├── README.md
├── Dockerfile
├── docker-compose.yml
├── .env.example
├── scripts/
│   ├── deploy.sh
│   └── healthcheck.sh
├── .github/
│   └── workflows/
│       ├── ci-cd.yml
│       └── deploy.yml
└── docs/
    ├── ARCHITECTURE.md
    └── OPERATIONAL_GUIDE.md
```

## Quick Start

### 1. Local Containerized Deployment

```bash
# Clone deployment repository
git clone https://github.com/your-team/deployment.git
cd deployment

# Prepare environment file
cp .env.example .env

# Launch services using Docker Compose
docker-compose up -d --build
```

### 2. Run Healthcheck
```bash
./scripts/healthcheck.sh
```

### 3. Automated Server Deployment
```bash
./scripts/deploy.sh production
```

## Architecture Overview

Refer to [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for full technical documentation on system components, sequence diagrams, and container isolation models.

## Operational Playbook

Refer to [`docs/OPERATIONAL_GUIDE.md`](docs/OPERATIONAL_GUIDE.md) for monitoring, logging, secret management, and incident response guidelines.

## License
MIT License
