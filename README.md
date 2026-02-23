# K8s Microservice Demo

A simple Go REST API demonstrating the full DevOps lifecycle: build → containerize → deploy to Kubernetes.

## Architecture

```mermaid
flowchart LR
    subgraph CI/CD
        A[Git Push] --> B[GitHub Actions]
        B --> C[Build & Test]
        C --> D[Docker Build]
    end
    
    subgraph K8s
        D --> E[Deployment]
        E --> F[Service]
        F --> G[Ingress]
        E --> H[HPA]
    end
```

## Endpoints

| Endpoint | Description |
|----------|-------------|
| `GET /` | Welcome message |
| `GET /health` | Health check (for K8s probes) |
| `GET /metrics` | Basic metrics (uptime, memory) |

## Quick Start

### Local
```bash
make run
# or
go run ./app
```

### Docker
```bash
make docker-run
```

### Kubernetes
```bash
kubectl apply -f k8s/
```

## Tech Stack

- **Language:** Go 1.21
- **Container:** Docker (multi-stage build)
- **Orchestration:** Kubernetes (Deployment, Service, Ingress, HPA)
- **CI/CD:** GitHub Actions

## License

MIT
