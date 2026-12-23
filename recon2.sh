#!/bin/bash
o=out.txt; > $o
for h in msgi.me app.messangi.com status.messangi.com; do
  r=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "https://$h/")
  echo "GET https://$h/ -> $r len=$(wc -c < /tmp/b) :: $(head -c 200 /tmp/b | tr -d '\n')" >> $o
done
for p in /v2/login /v2/users /v2/keys /v2/enterprises /v2/mlog /v1/mlog /v2/statistics/transactions /api/v1/ /v2/; do
  r=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -X POST -H "Content-Type: application/json" -d '{}' "https://msgi.me$p")
  echo "POST https://msgi.me$p -> $r len=$(wc -c < /tmp/b) :: $(head -c 250 /tmp/b | tr -d '\n')" >> $o
done
for p in /v2/login /v2/users /v2/keys /v2/mlog /v1/mlog /api/v1/; do
  r=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "https://app.messangi.com$p")
  echo "GET https://app.messangi.com$p -> $r len=$(wc -c < /tmp/b) :: $(head -c 250 /tmp/b | tr -d '\n')" >> $o
done
cat $o
