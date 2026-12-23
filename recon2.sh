#!/bin/bash
o=out.txt; > $o
echo "ip=$(curl -s --max-time 15 https://api.ipify.org)" >> $o
for u in "https://elastic.messangi.me/kingslanding/docs" "https://elastic.messangi.me/raven/docs"; do
  c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "$u"); echo "$u -> $c len=$(wc -c < /tmp/b) :: $(head -c 150 /tmp/b | tr -d '
')" >> $o
done
c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -X POST -H 'Content-Type: application/json' -d '{"username":"admin","password":"x"}' https://elastic.messangi.me/kingslanding/login); echo "login -> $c :: $(head -c 150 /tmp/b|tr -d '
')" >> $o
cat $o
