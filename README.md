# k8s-cost-optimizer

[English](README.md) · [Українська](README.uk.md)

Stateless FinOps **FastAPI** calculator for analyzing Kubernetes pod/fleet CPU and memory over-provisioning and estimating monthly cloud waste.

---

## Endpoints

- `GET /healthz` — Service health check
- `POST /api/v1/analyze` — Analyze a single workload's requested vs actual CPU/memory usage
- `POST /api/v1/analyze/batch` — Batch workload analysis
- `POST /api/v1/analyze/fleet` — Fleet-wide cost waste summary
- `GET /api/v1/pricing` — Reference instance/resource pricing table

## Quick Start

```bash
pip install -r requirements.txt
uvicorn finops.api:app --reload --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Testing & Linting

```bash
ruff check .
pytest -v tests/
```

## License

[MIT](LICENSE)
