#!/bin/bash
o=out.txt; > $o
probe(){ echo "### $1" >> $o; curl -skL --max-time 25 -D /tmp/h -o /tmp/b "$1" || true; grep -iE '^HTTP|^server|^location|^content-type|^www-auth|^set-cookie' /tmp/h | head -8 >> $o; echo "len=$(wc -c < /tmp/b) :: $(head -c 250 /tmp/b | tr -d '\n')" >> $o; }
for h in hoppscotch.messangi.com api-tools.messangi.com; do
  probe "https://$h/"
  probe "https://$h/backend"
  probe "https://$h/api"
  probe "https://$h/graphql"
  probe "https://$h/login"
  probe "https://$h/rest/auth/signin"
  probe "https://$h/backend/graphql"
done
echo "### msgi.me headers" >> $o
curl -sk --max-time 20 -X POST -H 'Content-Type: application/json' -d '{}' -D /tmp/h -o /tmp/b "https://msgi.me/v1/reports/sms-report"; cat /tmp/h | head -12 >> $o; echo "body=$(cat /tmp/b)" >> $o
echo "### elastic docs js" >> $o
curl -skL --max-time 30 -o /tmp/idx "https://elastic.messangi.me/kingslanding/docs"; grep -oE '(src|href)="[^"]+"' /tmp/idx | sort -u | head -20 >> $o
echo "=== idx size $(wc -c < /tmp/idx)" >> $o
head -c 500 /tmp/idx >> $o
cat $o
