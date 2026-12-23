#!/bin/bash
o=out.txt; > $o
echo "--- OPTIONS /v2/login"; curl -sk --max-time 20 -i -X OPTIONS "https://msgi.me/v2/login" | head -20 >> $o
echo "--- GET /v2/login"; curl -sk --max-time 20 -i "https://msgi.me/v2/login" | head -20 >> $o
echo "--- GET /v2/users"; curl -sk --max-time 20 -i "https://msgi.me/v2/users" | head -15 >> $o
echo "--- POST login json"; curl -sk --max-time 20 -i -X POST -H "Content-Type: application/json" -d '{"username":"gcbank-smpp","password":"x"}' "https://msgi.me/v2/login" | head -20 >> $o
echo "--- POST login form"; curl -sk --max-time 20 -i -X POST -d 'username=gcbank-smpp&password=x' "https://msgi.me/v2/login" | head -20 >> $o
echo "--- GET /v2/mlog"; curl -sk --max-time 20 -i "https://msgi.me/v2/mlog?limit=2" | head -15 >> $o
echo "--- dns"; getent hosts msgi.me >> $o 2>&1; curl -sk --max-time 20 -i -H "Host: msgi.me" "https://msgi.me/" | head -12 >> $o
cat $o
