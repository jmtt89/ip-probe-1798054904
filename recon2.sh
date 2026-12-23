#!/bin/bash
o=out.txt; > $o
while IFS=$'\t' read -r k t; do
  echo "### $k" >> $o
  for u in "https://elastic.messangi.me/kingslanding/v2/myself" "https://elastic.messangi.me/kingslanding/v2/mlog?limit=3" "https://elastic.messangi.me/kingslanding/v2/users" "https://elastic.messangi.me/kingslanding/v2/users/fcib-production"; do
    c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" -H "Authorization: Bearer $t" "$u")
    echo "$u -> $c :: $(head -c 250 /tmp/b | tr -d '\n')" >> $o
  done
done < toks.txt
cat $o
