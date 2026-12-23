#!/bin/bash
o=out.txt; > $o
i=${1:-0}
mapfile -t KS < keys.txt
for idx in $(seq $i ${#KS[@]}:20); do
  k="${KS[$idx]}"
  [ -z "$k" ] && continue
  for u in "https://msgi.me/v1/reports/sms-report" "https://elastic.messangi.me/raven/v1/reports/sms-report"; do
    c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -H "x-api-key: $k" -H "Authorization: Bearer $k" "$u")
    echo "[$idx] $u -> $c :: $(head -c 150 /tmp/b | tr -d '\n')" >> $o
    c2=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "$u?from=2026-12-01&to=2026-12-23&limit=2" -H "x-api-key: $k" -H "Authorization: Bearer $k")
    echo "[$idx] GETQ $c2 :: $(head -c 200 /tmp/b | tr -d '\n')" >> $o
  done
done
cat $o
