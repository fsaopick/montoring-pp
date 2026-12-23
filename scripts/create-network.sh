#!/usr/bin/env bash
set -euo pipefail

NETWORK_NAME="monitoring_system_p5"

if docker network inspect "$NETWORK_NAME" >/dev/null 2>&1; then
  echo "Сеть $NETWORK_NAME уже существует."
else
  docker network create "$NETWORK_NAME"
  echo "Создана сеть $NETWORK_NAME."
fi
