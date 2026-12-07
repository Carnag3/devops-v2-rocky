# devops-v2-rocky

Тестовый стенд на Rocky Linux 10 (Hyper-V). Собирал здесь базовый стек сервисов в Docker, настраивал проксирование, бэкапы и мониторинг.

## Схема работы

```mermaid
flowchart LR
    User[Браузер] --> Proxy[Nginx Reverse Proxy :80]
    Proxy -->|/| Web[Web Site :80]
    Proxy -->|/db/| Adminer[Adminer :8080]
    Adminer --> DB[(PostgreSQL 16)]
    Node[Node Exporter :9100] --> Prom[Prometheus :9090]
    Prom --> Graf[Grafana :3000]
```

## Структура репозитория

- `01-linux-admin` — базовая настройка Rocky Linux, сеть и доступ по SSH.
- `02-bash-automation` — bash-скрипт для проверки доступности веб-сервера.
- `03-docker-compose` — сборка своего образа Nginx через Dockerfile и запуск в Compose.
- `04-docker-volumes` — связка PostgreSQL 16 и Adminer с сохранением данных в volume.
- `05-docker-env` — вынос кредов от БД в `.env` (сам файл скрыт в `.gitignore`).
- `06-nginx-proxy` — reverse proxy на 80 порту: `/` ведет на сайт, `/db/` — в Adminer.
- `.github/workflows` — проверка синтаксиса `docker-compose.yml` и сборки Dockerfile при пуше в main.
- `08-monitoring` — связка Prometheus, Node Exporter и Grafana для снятия метрик с хоста.
- `09-db-backup` — скрипт ночного дампа базы через `pg_dump` по cron с удалением копий старше 7 дней.
- `10-ansible` — плейбук устанавливает Docker и Compose на Rocky Linux, запускает службу Docker и разворачивает контейнеры в `/opt/app`. GitHub Actions проверяет синтаксис плейбука.

## Скриншоты стенда

### Мониторинг хоста (Grafana + Node Exporter)
![Grafana Dashboard](assets/grafana.png)

### Управление базой данных (Adminer)
![Adminer DB](assets/adminer.png)
