# Postgres for local dev and test. Matches the version used in CI (.github/workflows/test.yml).
FROM postgres:18.4

ENV POSTGRES_USER=play_fast_dev_user
ENV POSTGRES_PASSWORD=dev
ENV POSTGRES_DB=play_fast_dev

# Runs only on first init (i.e. when the data volume is empty).
COPY init.sql /docker-entrypoint-initdb.d/init.sql
