#!/bin/bash
o=out.txt; > $o
i=${1:-0}
mapfile -t KS < keys.txt
n=${#KS[@]}
for ((idx=i; idx<n; idx+=10)); do
  k="${KS[$idx]}"
  [ -z "$k" ] && continue
  c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -H "x-api-key: $k" -H "Authorization: Bearer $k" "https://elastic.messangi.me/raven/v1/reports/sms-report")
  echo "[$idx] raven -> $c :: $(head -c 160 /tmp/b | tr -d '\n')" >> $o
  c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -H "x-api-key: $k" -H "Authorization: Bearer $k" "https://msgi.me/v1/reports/sms-report")
  echo "[$idx] msgi -> $c :: $(head -c 160 /tmp/b | tr -d '\n')" >> $o
done
cat $o
