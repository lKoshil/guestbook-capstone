# Базовый образ с конкретной версией Python
FROM python:3.12-slim

# Устанавливаем uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Рабочая директория
WORKDIR /app

# Сначала копируем файлы зависимостей (для кэширования слоя)
COPY pyproject.toml uv.lock ./

# Устанавливаем зависимости (только production, без dev)
RUN uv sync --frozen --no-dev --no-install-project

# Теперь копируем код приложения
COPY . .

# Устанавливаем сам проект
RUN uv sync --frozen --no-dev

# Переменная окружения для uvicorn
ENV PYTHONUNBUFFERED=1

# Открываем порт
EXPOSE 8000

# Запуск приложения (--host 0.0.0.0 обязательно!)
CMD ["uv", "run", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]