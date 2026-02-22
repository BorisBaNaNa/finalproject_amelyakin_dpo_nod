install:
	poetry install

project:
	poetry run project

build:
	poetry build

publish:
	poetry publish --dry-run

package-install:
	python3 -m pip install dist/*.whl

lint:
	poetry run ruff check .

update: build
	python3 -m pip install --upgrade --no-index --find-links=dist/ finalproject-amelyakin_dpo_nod

uninstall:
	python3 -m pip uninstall finalproject-amelyakin_dpo_nod