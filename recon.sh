#!/bin/bash
out=out.txt
> $out
for h in psql-prod.messangi.me psql-lla.messangi.me psql-stg.messangi.me bao.messangi.me rabbitmq-qa.internal.messangi.me hoppscotch.messangi.com api-tools.messangi.com api-tools.admin.messangi.me elastic.messangi.me qaenv.messangi.me staging-aws.messangi.me msgi.me loyappty-dev.messangi.me; do
  c=$(curl -sk -o /tmp/o -w "%{http_code}" --max-time 15 "https://$h/" || echo ERR)
  echo "$h -> $c :: $(head -c 120 /tmp/o | tr -d '\n')" >> $out
done
echo "== bao ==" >> $out
for p in /v1/sys/health /v1/sys/seal-status /ui/vault/auth; do
  c=$(curl -sk -o /tmp/o -w "%{http_code}" --max-time 15 "https://bao.messangi.me$p" || echo ERR)
  echo "$p -> $c :: $(head -c 150 /tmp/o | tr -d '\n')" >> $out
done
echo "== psql ==" >> $out
for p in / /api/databases /login; do
  c=$(curl -sk -o /tmp/o -w "%{http_code}" --max-time 15 "https://psql-prod.messangi.me$p" || echo ERR)
  echo "$p -> $c :: $(head -c 120 /tmp/o | tr -d '\n')" >> $out
done
cat $out
