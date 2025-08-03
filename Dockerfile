FROM python:3.9-slim

WORKDIR /app

RUN pip install poetry

# Copy dependency files first
COPY pyproject.toml poetry.lock ./

# Install dependencies
RUN poetry install --only main --no-interaction --no-ansi --no-root

# Copy the rest of the application
COPY . .

# Install the current project
RUN poetry install --only main --no-interaction --no-ansi

ENTRYPOINT ["poetry", "run", "python", "-m", "gpt2giga"]
CMD ["--host", "0.0.0.0", "--port", "8090"]
