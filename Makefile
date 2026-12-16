.PHONY: install run test lint clean

install:
	pip install -r requirements.txt

run:
	uvicorn finops.api:app --reload --host 0.0.0.0 --port 8000

test:
	pytest -v tests/

lint:
	ruff check .

clean:
	python -c "import shutil, pathlib; [shutil.rmtree(p, ignore_errors=True) for p in pathlib.Path('.').rglob('__pycache__')]"
