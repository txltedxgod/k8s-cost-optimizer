# k8s-cost-optimizer

[English](README.md) · [Українська](README.uk.md)

Stateless FinOps-калькулятор на **FastAPI** для аналізу надлишкового виділення CPU і пам’яті в подах/флоті Kubernetes та оцінки щомісячних витрат.

---

## Ендпоїнти

- `GET /healthz` — Перевірка стану сервісу
- `POST /api/v1/analyze` — Аналіз запитаних і фактичних ресурсів одного навантаження
- `POST /api/v1/analyze/batch` — Пакетний аналіз списку навантажень
- `POST /api/v1/analyze/fleet` — Зведена оцінка витрат по флоту
- `GET /api/v1/pricing` — Довідкова таблиця вартості ресурсів

## Швидкий старт

```bash
pip install -r requirements.txt
uvicorn finops.api:app --reload --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Тестування та лінтинг

```bash
ruff check .
pytest -v tests/
```

## Ліцензія

[MIT](LICENSE)
