FROM node:22-bookworm AS frontend-build

WORKDIR /front_end

COPY package*.json ./
RUN npm install -g pnpm@latest-10
RUN pnpm install

COPY . .
RUN pnpm run build

FROM python:3.14-slim-bookworm

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV POETRY_VIRTUALENVS_CREATE=false
ENV DJANGO_SETTINGS_MODULE=config.settings.prod

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip poetry

COPY pyproject.toml poetry.lock /app/
RUN poetry install --only main

COPY . /app/
COPY --from=frontend-build /front_end/front_end/build /app/static_files/

RUN chmod +x /app/entrypoint.sh

EXPOSE 8000

CMD ["/app/entrypoint.sh"]
