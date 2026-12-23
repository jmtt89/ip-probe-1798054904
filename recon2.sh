#!/bin/bash
o=out.txt; > $o
run(){ local hdr="$1"; local n=0; local r=0
  for k in $(seq 1 40); do
    ip="10.$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
    c=$(curl -sk --max-time 15 -o /dev/null -w "%{http_code}" -X POST -H 'Content-Type: application/json' ${hdr:+-H "$hdr: $ip"} -d '{"username":"admin","password":"x"}' https://elastic.messangi.me/kingslanding/login || echo ERR)
    [ "$c" = "401" ] && n=$((n+1)); [ "$c" != "401" ] && r=$((r+1))
  done
  echo "$hdr -> 401=$n other=$r" >> $o
}
echo "baseline (no hdr)" > $o; run ""
run "X-Forwarded-For"
run "X-Real-IP"
run "Client-IP"
run "True-Client-IP"
run "X-Forwarded"
cat $o
