#!/bin/bash
o=out.txt; > $o
paths="/v2/statistics/balance /v2/statistics/transactions /v2/statistics/summary /v2/statistics /v2/statistics/usage /v2/statistics/sms /v2/statistics/messages /v2/statistics/reports /v2/statistics/balance?limit=5 /v2/statistics/transactions?limit=5 /v2/statistics/transactions?page=1"
for p in $paths; do
  r=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "https://elastic.messangi.me/kingslanding$p")
  echo "$p -> $r len=$(wc -c < /tmp/b) :: $(head -c 500 /tmp/b | tr -d '\n')" >> $o
done
# POST variants on statistics
for p in "/v2/statistics/transactions" "/v2/statistics/balance"; do
  r=$(curl -sk --max-time 20 -X POST -H "Content-Type: application/json" -d '{}' -o /tmp/b -w "%{http_code}" "https://elastic.messangi.me/kingslanding$p")
  echo "POST $p -> $r len=$(wc -c < /tmp/b) :: $(head -c 500 /tmp/b | tr -d '\n')" >> $o
done
cat $o
