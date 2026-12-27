#!/bin/sh
# Refresh one shared snapshot independently of the web server.
while :; do
 if curl -fsS --max-time 10 https://api-production-6622e.up.railway.app/api/products -o /tmp/catalog.json; then
  { printf '{"timestamp":%s,"catalog":' "$(date +%s)"; cat /tmp/catalog.json; printf '}'; } >/tmp/stock.next && mv /tmp/stock.next /tmp/stock.json
 fi
 sleep 60
done
