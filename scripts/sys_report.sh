#!/bin/bash

host_name=$(hostname)
today=$(date +%F)

printf 'Hostname: %s\n' "$host_name"
printf 'Date: %s\n' "$today"
printf 'Current user: %s\n' "$(whoami)"
printf 'Disk usage for /:\n'
df -h /
