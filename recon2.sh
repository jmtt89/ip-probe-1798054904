#!/bin/bash
o=out.txt; > $o
for p in /v1/messages /v1/reports/sms-report /v1/reports/sms-report-pageable /v1/reports; do
  echo "== POST $p" >> $o
  curl -sk --max-time 20 -X POST -H 'Content-Type: application/json' -d '{}' -D /tmp/h -o /tmp/o "https://msgi.me$p" || true
  grep -iE '^HTTP|^allow|^content-type|^www-auth' /tmp/h >> $o
  echo "BODY: $(head -c 300 /tmp/o | tr -d '\n')" >> $o
done
echo "== GET /docs/" >> $o
curl -skL --max-time 20 -D /tmp/h -o /tmp/o "https://msgi.me/docs/" || true
grep -iE '^HTTP|^location|^content-type' /tmp/h >> $o
echo "BODY: $(head -c 800 /tmp/o | tr -d '\n')" >> $o
echo "== GET /docs (303)" >> $o
curl -sk --max-time 20 -D /tmp/h -o /tmp/o "https://msgi.me/docs" || true
grep -iE '^HTTP|^location|^content-type' /tmp/h >> $o
cat $o
