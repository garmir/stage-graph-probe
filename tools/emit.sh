#!/usr/bin/env bash
# usage: emit.sh LABEL COUNT DELAY_SECONDS
set -euo pipefail

label=$1
count=$2
delay=$3

for i in $(seq 1 "$count"); do
  printf '%s %03d/%03d %s\n' "$label" "$i" "$count" "$(date -u +%H:%M:%S)"
  sleep "$delay"
done
