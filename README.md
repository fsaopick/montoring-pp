# Monitoring infrastructure

Конфигурация учебной инфраструктуры мониторинга для практических работ.

## Состав

- Grafana отображает дашборды.
- Prometheus получает метрики приложения Chinazes.
- InfluxDB хранит показатели компьютера и сети.
- Telegraf собирает ping, память и диск.
- PostgreSQL развёрнут как отдельная база данных в общей сети.

Все сервисы используют внешнюю сеть Docker `monitoring_system_p5`.

## Подготовка

```bash
docker network create monitoring_system_p5
cp .env.example .env
```

В файле `.env` укажите токен InfluxDB. Скопируйте
`influxdb/telegraf/telegraf.conf.example` в `telegraf.conf` перед запуском.

Вместо ручного создания сети можно выполнить:

```bash
chmod +x scripts/create-network.sh scripts/check-services.sh
./scripts/create-network.sh
```

## Запуск

```bash
docker compose -f influxdb/docker-compose.yaml up -d
docker compose -f grafana/docker-compose.yaml up -d
docker compose -f postgres/docker-compose.yaml up -d
docker compose -f chinazes/docker-compose.yaml up -d --build
```

После запуска доступны Grafana на `http://localhost:3819`, Prometheus на
`http://localhost:9174` и приложение Chinazes на `http://localhost:8000`.

## Проверка развёртывания

Скрипт ниже выводит работающие контейнеры и проверяет, что они подключены к
единой сети мониторинга:

```bash
./scripts/check-services.sh
```
