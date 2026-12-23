#!/usr/bin/env bash
set -euo pipefail

NETWORK_NAME="monitoring_system_p5"
SERVICES=(grafana prometheus influxdb telegraf postgres chinazes-app)

echo "Контейнеры мониторинга:"
docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'

echo
echo "Контейнеры в сети $NETWORK_NAME:"
docker network inspect "$NETWORK_NAME" \
  --format '{{range $id, $container := .Containers}}{{println $container.Name}}{{end}}'

echo
for service in "${SERVICES[@]}"; do
  if docker ps --format '{{.Names}}' | grep -Fxq "$service"; then
    echo "[UP] $service"
  else
    echo "[--] $service не запущен"
  fi
done
