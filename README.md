# Django Example application readme

This is a simple Django application that can be used as a starting point for building a web application. It includes a basic setup for connecting to a PostgreSQL database and can be easily deployed to Azure using the provided Terraform configuration.

## Getting Started
To get started, follow these steps:
1. Clone the repository and navigate to the `django-app` directory.

## Run the application locally
Run the application locally by running:
``` bash
npm install
npm run build
make build
make up
```

This will start the application and make it available at `http://localhost:8000`.

## Deploy the application to Azure

To deploy the application to Azure Container Registry run the following command:
``` bash
make acr-login
make build-artifact image_tag=0.1.0
```