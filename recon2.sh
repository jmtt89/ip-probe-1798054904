#!/bin/bash
o=out.txt; > $o
echo "== redirects ==" >> $o
for h in hoppscotch.messangi.com api-tools.messangi.com; do
  curl -sk --max-time 20 -D /tmp/h -o /dev/null "https://$h/" || true
  echo "--- $h" >> $o; grep -iE '^HTTP|^location|^server' /tmp/h >> $o
  L=$(grep -i '^location:' /tmp/h | head -1 | tr -d '\r')
  if [ -n "$L" ]; then
    U=${L#*: }; U=$(echo $U | sed 's/^ //')
    case "$U" in http*) :;; *) U="https://$h$U";; esac
    echo "FOLLOW $U" >> $o
    curl -skL --max-time 20 -D /tmp/h2 -o /tmp/o "$U" || true
    grep -iE '^HTTP|^location|^content-type' /tmp/h2 >> $o
    echo "BODY: $(head -c 300 /tmp/o | tr -d '\n')" >> $o
  fi
done
echo "== msgi.me paths ==" >> $o
for p in / /v1 /v1/messages /v1/reports/sms-report /v1/reports/sms-report-pageable /v1/reports /docs /openapi.json /swagger-ui/index.html /v3/mlog /health; do
  c=$(curl -sk -o /tmp/o -w "%{http_code}" --max-time 15 "https://msgi.me$p" || echo ERR)
  echo "$p -> $c :: $(head -c 180 /tmp/o | tr -d '\n')" >> $o
done
echo "== loyappty-dev ==" >> $o
for p in / /kingslanding/docs /kingslanding/v2/myself /kingslanding/login /kingslanding/v2/users /kingslanding/v2/keys; do
  c=$(curl -sk -o /tmp/o -w "%{http_code}" --max-time 15 "https://loyappty-dev.messangi.me$p" || echo ERR)
  echo "$p -> $c :: $(head -c 180 /tmp/o | tr -d '\n')" >> $o
done
cat $o
