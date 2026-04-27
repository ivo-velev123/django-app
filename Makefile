.PHONY: build
build-local:
	docker build -f Dockerfile.dev -t register-short-term-let-django .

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
