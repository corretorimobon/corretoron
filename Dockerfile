FROM docker:latest

RUN apk add --no-cache \
    docker-compose \
    bash \
    curl \
    postgresql-client \
    git

WORKDIR /app

COPY docker-compose.yml .
COPY .env .
COPY scripts/ ./scripts/
COPY workflows/ ./workflows/

RUN chmod +x scripts/*.sh

EXPOSE 3000 5678 8080 6379 5432

CMD ["docker-compose", "up"]
