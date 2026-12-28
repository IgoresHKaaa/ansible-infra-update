#!/usr/bin/env bash

LOG="/opt/infra-update-test/evidence/availability.log"

while true; do
    timestamp=$(date -u '+%Y-%m-%dT%H:%M:%S.%3NZ')

    if code=$(curl -s \
        --connect-timeout 1 \
        --max-time 2 \
        -o /dev/null \
        -w '%{http_code}' \
        http://127.0.0.1:8080/) && [ "$code" = "200" ]; then

        echo "$timestamp UP HTTP=$code" >> "$LOG"
    else
        echo "$timestamp DOWN HTTP=${code:-000}" >> "$LOG"
    fi

    sleep 0.5
done
