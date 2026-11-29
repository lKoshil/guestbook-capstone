# Guestbook Capstone

FastAPI-приложение "Гостевая книга" с PostgreSQL, контейнеризация Docker и CI/CD через GitHub Actions.

## Возможности

- REST API на FastAPI
- База данных PostgreSQL
- Docker Compose с healthcheck и volume
- CI: линтер Ruff + pytest на каждый push/PR
- CD: автоматическая публикация образа в ghcr.io
- Версионирование релизов через git-теги (semver)
- Возможность отката на предыдущую версию

## Быстрый старт

```bash
git clone https://github.com/lKoshil/guestbook-capstone.git
cd guestbook-capstone
cp .env.example .env
docker compose up -d

