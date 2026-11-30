#!/bin/bash
echo "=== Проверка диска ==="
df -h /
echo "=== Проверка памяти ==="
free -h
echo "=== Статус Nginx ==="
systemctl is-active nginx

STATUS=$(systemctl is-active nginx)

if [ "$STATUS" != "active" ]; then
  echo "Nginx остановлен ($STATUS). Перезапускаем..."
  sudo systemctl restart nginx
fi
