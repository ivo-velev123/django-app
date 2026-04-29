django-run = docker compose run --rm django
# Run a command in the existing Django container
django-exec = docker compose exec django
# Run on existing Django container if available otherwise a new one
django := ${if $(shell docker ps -q -f name=django),$(django-exec),$(django-run)}

ACR_NAME ?= stldevacr
ACR_LOGIN_SERVER ?= $(ACR_NAME).azurecr.io
IMAGE_NAME ?= stl-django
IMAGE_TAG ?= latest

build: # Build containers
	docker compose build

up: # Run containers
	docker compose up

down: # Stop containers
	docker compose down

bash: # Run bash in the django container
	$(django) bash

manage:
	$(django) python3 manage.py $(cmd)

shell: # Open a Django shell in the Django container
	$(django) python3 manage.py shell

migrate: # Migrate
	$(django) python3 manage.py migrate

migrations: # Create migrations
	$(django) python3 manage.py makemigrations

check-migrations: # Check for missing migrations
	$(django) python3 manage.py makemigrations --check

show-migrations: # List all migrations with an indication of whether they have been run or not
	$(django) python3 manage.py showmigrations

superuser: # Create a superuser
	$(django) python manage.py shell --command="from django.contrib.auth import get_user_model; get_user_model().objects.create_superuser(username='admin', email='admin@admin.com', password='password', first_name='admin', last_name='test')"

collectstatic: # Collect static
	$(django) python3 manage.py collectstatic
	
.PHONY: build-artifact
build-artifact:
		make export-env-vars
		docker buildx build \
		--platform linux/amd64 \
		-f Dockerfile \
		-t $(ACR_LOGIN_SERVER)/$(IMAGE_NAME):$(IMAGE_TAG) \
		--push .
		
.PHONY: acr-login
acr-login:
	az acr login --name $(ACR_NAME)

.PHONY: push-artifact
push-artifact: acr-login
	docker push $(ACR_LOGIN_SERVER)/$(IMAGE_NAME):$(IMAGE_TAG)

build:
	docker compose build

up:
	docker compose up

down:
	docker compose down

export-env-vars:
	echo "Exporting environment variables from .env.ci..."
	set -o allexport; source .env.ci; set +o allexport
