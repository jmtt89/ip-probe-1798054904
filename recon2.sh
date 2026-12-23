#!/bin/bash
mkdir -p d; cd d
curl -sk --max-time 30 -o index.html "https://elastic.messangi.me/kingslanding/docs/" ; wc -c index.html
grep -oE '(src|href)="[^"]+"' index.html | sed 's/.*="//;s/"//' | sort -u > assets.txt; cat assets.txt
i=0
while read -r a; do
  case "$a" in http*) u="$a";; /*) u="https://elastic.messangi.me$a";; *) u="https://elastic.messangi.me/kingslanding/docs/$a";; esac
  i=$((i+1)); curl -sk --max-time 30 -o "f$i.bin" "$u"
done < assets.txt
ls -la
echo "=== grep ==="
grep -ohE '(api[_-]?key|apiKey|client[_-]?secret|clientId|bearer|authorization|token|secret)[^,;{}"]{0,60}' f*.bin 2>/dev/null | head -40
echo "=== urls ==="
grep -ohE 'https?://[a-zA-Z0-9._/-]+' f*.bin 2>/dev/null | sort -u | head -60
