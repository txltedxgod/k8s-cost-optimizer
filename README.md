# k8s-cost-optimizer

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/k8s-cost-optimizer/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/k8s-cost-optimizer/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

Stateless FinOps **FastAPI** calculator for analyzing Kubernetes pod/fleet CPU and memory over-provisioning and estimating monthly cloud waste.

## Highlights

- **Focused Python codebase** — structured around `.ruff_cache/ (0.17.5, CACHEDIR.TAG)`.
- **Automated verification** — includes local checks and GitHub Actions CI.
- **HTTP API** — exposes `5` documented route(s) including `GET /healthz`.

---

## Architecture

```mermaid
flowchart LR
    CLI[Client / HTTP] --> API[FastAPI / App Entrypoint]
    API --> SVC[Core Logic & Storage]
```

## Project layout

```text
.ruff_cache/ (0.17.5, CACHEDIR.TAG)
CONTRIBUTING.md
Dockerfile
Makefile
SECURITY.md
assets/ (demo.gif, demo.mp4)
docker-compose.yml
finops/ (__init__.py, analyzer.py, api.py, pricing.py)
optimizer/ (metrics.py)
pyproject.toml
requirements.txt
tests/ (test_api.py, test_finops.py, test_metrics.py)
```

## Quick start

```bash
pip install -r requirements.txt
uvicorn finops.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## API endpoints

- `GET /healthz`
- `POST /api/v1/analyze`
- `POST /api/v1/analyze/batch`
- `POST /api/v1/analyze/fleet`
- `GET /api/v1/pricing`

## Testing

```bash
ruff check .
pytest -v tests/
```

## License

[MIT](LICENSE)
