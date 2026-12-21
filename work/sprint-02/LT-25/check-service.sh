#!/bin/bash
FILE="/opt/pm01-s2/status.txt"

if [ ! -f "$FILE" ]; then
    echo "FAIL: file $FILE not found"
    exit 1
fi

CONTENT=$(cat "$FILE")

if [ "$CONTENT" = "unit=LT-25" ]; then
    echo "OK: $FILE contains correct unit=LT-25"
    exit 0
else
    echo "FAIL: expected 'unit=LT-25', got '$CONTENT'"
    exit 2
fi
