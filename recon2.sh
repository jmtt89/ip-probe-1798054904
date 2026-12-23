#!/bin/bash
o=out.txt; > $o
for base in "https://elastic.messangi.me" "https://elastic.messangi.me/kingslanding"; do
 for p in /actuator /actuator/env /actuator/health /actuator/info /actuator/mappings /actuator/configprops /actuator/beans /actuator/loggers /actuator/threaddump /actuator/metrics /actuator/scheduledtasks /actuator/sessions /actuator/httptrace /actuator/auditevents /actuator/conditions /actuator/features /actuator/integrations /actuator/caches /actuator/tenants /actuator/version /actuator/jwts /actuator/secrets /download/ /activate/ /forgot/ ; do
  c=$(curl -sk --max-time 20 -o /tmp/b -w "%{http_code}" "$base$p" || echo ERR)
  sz=$(wc -c < /tmp/b)
  echo "$base$p -> $c len=$sz :: $(head -c 200 /tmp/b | tr -d '\n')" >> $o
 done
done
cat $o
