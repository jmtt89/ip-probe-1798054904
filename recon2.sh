#!/bin/bash
o=out.txt; > $o
mkdir -p d2; cd d2
for u in "https://elastic.messangi.me/kingslanding/docs" "https://elastic.messangi.me/kingslanding/docs/" ; do
  curl -skL --max-time 30 -o index.html "$u"; echo "URL $u size=$(wc -c < index.html)" >> $o
  grep -oE '(src|href)="[^"]+"' index.html | sed 's/.*="//;s/"//' | sort -u > assets.txt
  [ -s assets.txt ] && break
done
cat assets.txt >> $o
i=0
while read -r a; do
  case "$a" in http*) u="$a";; /*) u="https://elastic.messangi.me$a";; *) u="https://elastic.messangi.me/kingslanding/docs/$a";; esac
  i=$((i+1)); curl -skL --max-time 40 -o "f$i.bin" "$u"; echo "asset $i $u size=$(wc -c < f$i.bin)" >> $o
done < assets.txt
echo "=== keys ===" >> $o
grep -ohiE '(api[_-]?key|apiKey|client[_-]?secret|clientId|bearer|authorization|secret)["'"'"']?\s*[:=]\s*["'"'"'][^"'"'"']{4,80}["'"'"']' f*.bin 2>/dev/null | head -40 >> $o
echo "=== urls ===" >> $o
grep -ohE 'https?://[a-zA-Z0-9._:/-]+' f*.bin 2>/dev/null | sort -u | head -80 >> $o
cp index.html ../docs_index.html 2>/dev/null
cat $o
