#!/bin/sh
set -eu
force=false
[ "$1" = -f ] && force=true && shift
worker=$1
text=$(cat)
record() { rex block call -b "$worker" program_status | jq -r '.records[] | select(.id == null) | "\(.state) \(.updated_at)"'; }
state() { record | cut -d ' ' -f 1; }
s=$(state)
if [ "$s" = working ] && ! $force; then
  printf '\033' | rex send -b "$worker"
  i=0
  while s=$(state) && [ "$s" = working ] && [ $i -lt 10 ]; do
    sleep 1
    i=$((i + 1))
  done
fi
case $s in
  idle | done) ;;
  working) $force || {
    echo "$worker: working, not sent; if its screen shows it stopped, use -f" >&2
    exit 1
  } ;;
  *)
    echo "$worker: $s, not sent" >&2
    exit 1
    ;;
esac
printf '%s' "$text" | rex send -b "$worker"
sleep 1
before=$(record)
printf '\r' | rex send -b "$worker"
for _ in 1 2 3 4 5; do
  sleep 1
  [ "$(record)" != "$before" ] && exit 0
done
echo "$worker: not submitted" >&2
exit 1
