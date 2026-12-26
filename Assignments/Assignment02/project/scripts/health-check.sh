#!/usr/bin/env bash

LOG_FILE="/var/log/backend-health.log"

while true; do
    for server in web-1:10.0.10.187 web-2:10.0.10.181 web-3:10.0.10.138; do
        name="${server%%:*}"
        ip="${server#*:}"

        if curl -fsS --max-time 5 "http://$ip/" > /dev/null; then
            echo "$(date '+%F %T') $name ($ip) HEALTHY" | tee -a "$LOG_FILE"
        else
            echo "$(date '+%F %T') ALERT: $name ($ip) UNHEALTHY" | tee -a "$LOG_FILE"
        fi
    done

    sleep 30
done
