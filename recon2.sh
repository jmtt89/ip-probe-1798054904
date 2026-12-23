#!/bin/bash
o=out.txt; > $o
p(){ echo "### GET $1" >> $o; curl -sk --max-time 20 -D /tmp/h -o /tmp/b "$1" || true; grep -iE '^HTTP|^content-type|^allow|^www-auth|^location' /tmp/h | head -5 >> $o; echo "len=$(wc -c < /tmp/b) :: $(head -c 300 /tmp/b | tr -d '\n')" >> $o; }
q(){ echo "### POST $1" >> $o; curl -sk --max-time 20 -X POST -H 'Content-Type: application/json' -d "${2:-{\\}}" -D /tmp/h -o /tmp/b "$1" || true; grep -iE '^HTTP|^content-type|^allow|^www-auth' /tmp/h | head -5 >> $o; echo "len=$(wc -c < /tmp/b) :: $(head -c 300 /tmp/b | tr -d '\n')" >> $o; }
B=https://elastic.messangi.me
p $B/raven/docs
p $B/raven/v1/reports/sms-report
p "$B/raven/v1/reports/sms-report?from=2026-12-01&to=2026-12-23&limit=5"
p $B/raven/v1/reports/sms-report/count
p $B/raven/v1/mlog
p $B/raven/v1/reports/sms-delivery
p $B/raven/v1/messages
p $B/missandei/v2/mlog?limit=3
p $B/missandei/v3/mlog?limit=3
p "$B/kingslanding/v2/mlog?limit=3"
q $B/raven/v1/reports/sms-report
q "$B/raven/v1/reports/sms-report?limit=3"
cat $o
