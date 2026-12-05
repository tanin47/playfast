#!/usr/bin/env bash
# Builds and runs Postgres for dev and test in the foreground. Ctrl+C to stop.
# Data is kept in the `play_fast_pgdata` Docker volume.
set -euo pipefail

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

docker build -t play_fast_postgres "${DIR}/postgres"
exec docker run --rm \
  --name play_fast_postgres \
  -p 5432:5432 \
  -v play_fast_pgdata:/var/lib/postgresql \
  play_fast_postgres
