#!/bin/bash

status_code=$(curl --silent --output /dev/null --write-out '%{http_code}' --max-time 10 http://localhost)
curl_status=$?

if [[ $curl_status -eq 0 && "$status_code" == "200" ]]; then
    printf 'OK\n'
    exit 0
fi

if [[ $curl_status -ne 0 || -z "$status_code" ]]; then
    status_code=${status_code:-000}
fi
printf 'FAIL (HTTP %s)\n' "$status_code"
exit 1
