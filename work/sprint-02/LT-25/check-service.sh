#!/bin/bash
# check-service.sh — проверка HTTP-кода сервиса варианта LT-25
URL="${1:-http://127.0.0.1:8080/api/health}"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$HTTP_CODE" = "200" ]; then
    echo "OK: $URL returned HTTP $HTTP_CODE"
    exit 0
else
    echo "FAIL: $URL returned HTTP $HTTP_CODE"
    exit 1
fi
