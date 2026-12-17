#!/bin/sh
# Writes version.json from index.html
cd "$(dirname "$0")" || exit 1
v=$(sed -n "s/.*const APPV='\([0-9.]*\)'.*/\1/p" index.html)
[ -n "$v" ] || { echo "APPV not found"; exit 1; }
printf '{"v": "%s", "size": %s}\n' "$v" "$(wc -c < index.html | tr -d ' ')" > version.json
cat version.json
