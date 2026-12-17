# k8s-cost-optimizer

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/k8s-cost-optimizer/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/k8s-cost-optimizer/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

Stateless FinOps-калькулятор на **FastAPI** для аналізу надлишкового виділення CPU і пам’яті в подах/флоті Kubernetes та оцінки щомісячних витрат.

## Ключові особливості

- **Чітка структура на Python** — основні компоненти зосереджені в `.ruff_cache/ (0.17.5, CACHEDIR.TAG)`.
- **Автоматична перевірка** — локальні тести та GitHub Actions CI.
- **HTTP API** — надає `5` маршрутів, зокрема `GET /healthz`.

---

## Архітектура

```mermaid
flowchart LR
    CLI[Клієнт / HTTP] --> API[FastAPI / Точка входу]
    API --> SVC[Основна логіка та сховище]
```

## Структура проєкту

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

## Швидкий старт

```bash
pip install -r requirements.txt
uvicorn finops.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Ендпоїнти API

- `GET /healthz`
- `POST /api/v1/analyze`
- `POST /api/v1/analyze/batch`
- `POST /api/v1/analyze/fleet`
- `GET /api/v1/pricing`

## Тестування

```bash
ruff check .
pytest -v tests/
```

## Ліцензія

[MIT](LICENSE)
