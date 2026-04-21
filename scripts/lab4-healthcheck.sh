#!/usr/bin/env bash
set -euo pipefail

# Проверяем доступность сервиса (HTTP 200)
if curl -f -s -o /dev/null http://127.0.0.1:8000/; then
    echo "Service is healthy (HTTP 200)"
    exit 0
else
    echo "Service is NOT healthy"
    exit 1
fi
