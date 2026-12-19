#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

for svc in duckdns adguard nginx-proxy-manager wg-easy portainer dashy; do
  echo "Avvio $svc..."
  (cd "infrastruttura/$svc" && docker compose up -d)
done
