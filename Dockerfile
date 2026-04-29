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

COPY . /app/
COPY --from=frontend-build /src/static/ /app/static_files/

RUN chmod +x /app/entrypoint-dev.sh

EXPOSE 8000

CMD ["/app/entrypoint-dev.sh"]
