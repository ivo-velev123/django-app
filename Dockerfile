FROM node:22-bookworm AS frontend-build

WORKDIR /src

COPY package*.json ./
RUN npm install -g pnpm@latest-10
RUN pnpm install

COPY . .
RUN pnpm run build

FROM python:3.14-slim-bookworm

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV POETRY_VIRTUALENVS_CREATE=false
ENV DJANGO_SETTINGS_MODULE=config.settings

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip
RUN pip install gunicorn

COPY . /app/
RUN pip install -r requirements.txt

COPY --from=frontend-build /src/static/ /app/static/
COPY entrypoint.azure.sh /app/entrypoint.azure.sh
RUN chmod +x /app/entrypoint.azure.sh

CMD ["/app/entrypoint.azure.sh"]
EXPOSE 8000
