# System Architecture Specification

## Overview

The System is composed of three decoupled, independently deployable repositories:

1. **`agent-core`**: Main Agent Workflow & Core LLM Reasoning Engine.
2. **`eval-framework`**: Evaluation Framework, Patch Validator, & Benchmark Testing Suite.
3. **`deployment`**: Docker Infrastructure, Orchestration, CI/CD, & Operations.

```mermaid
graph TD
    A[Input Workflow Data / Untrusted Contexts] --> B[agent-core Engine]
    B -->|Query Payload| C[OpenRouter LLM API / Claude 3.5 Sonnet]
    C -->|Vulnerability JSON & Patch Diffs| B
    B -->|Output Patches & Results CSV| D[eval-framework Engine]
    D -->|Evaluation Metrics & Validation Reports| E[Dashboard / Reports]
```

## Security & Isolation

- **Unprivileged Runtime Execution**: Containers run as non-root user `agentuser`.
- **Environment Variable Isolation**: Tainted untrusted inputs are assigned strictly to step-level `env:` blocks during patch generation to eliminate direct command string interpolation.
