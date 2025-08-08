DJANGO_APP=django-shell
DB_APP=db-shell

ifeq ("${PWD}", "/var/www/shell")
	DOCKER_COMMAND=
else
	DOCKER_COMMAND=docker-compose exec ${DJANGO_APP}
endif

build-release:
	docker build -t shell_app:release . \
	--build-arg ENVIRONMENT=production \
	--build-arg KNOWN_HOSTS=$(ssh-keyscan github.com)

run-release:
	docker run -d --rm -it \
	--name shell_app_release \
	-p 8002:8000 \
	shell_app:release \
	django

run-release-setup-network:
	docker network connect shell_app_default shell_app_release

build:
	docker-compose build

run:
	docker-compose up -d $(or $(container),$(filter-out $@,$(MAKECMDGOALS)))

stop:
	docker-compose down $(or $(container),$(filter-out $@,$(MAKECMDGOALS)))

logs:
	docker-compose logs -f $(or $(container),$(filter-out $@,$(MAKECMDGOALS)))

shell:
	${DOCKER_COMMAND} bash

shell-db:
	docker-compose exec ${DB_APP} bash

showmigrations:
	${DOCKER_COMMAND} python manage.py showmigrations

makemigrations:
	${DOCKER_COMMAND} python manage.py makemigrations

migrate:
	${DOCKER_COMMAND} python manage.py migrate

test:
	${DOCKER_COMMAND} pytest -n 2 .

coverage:
	${DOCKER_COMMAND} pytest -n 2 --cov=app --cov-fail-under=95 --cov-report term-missing --disable-warnings --cov-report xml .

lint:
	${DOCKER_COMMAND} ruff check .

format:
	${DOCKER_COMMAND} ruff format .

update-requirements:
	${DOCKER_COMMAND} pip-compile requirements/dev.in 
	${DOCKER_COMMAND} pip-compile requirements/prod.in

pip-install:
	${DOCKER_COMMAND} pip install -r requirements/$(or $(target_file),dev).txt

pip-compile:
	${DOCKER_COMMAND} pip-compile -v requirements/$(or $(target_file),dev).in
