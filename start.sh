#!/usr/bin/env bash
set -euo pipefail

# Carrega variáveis do arquivo .env se existir
if [ -f ".env" ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Sobe os serviços
docker compose up -d