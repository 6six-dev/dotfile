#!/usr/bin/env bash
op=$1
dir=$2
step=30

fl=$(mmsg get focusing-client 2>/dev/null | jq -r \
  '[.. | objects | to_entries[] | select(.key | test("float"; "i")) | .value][0] // false')

case "$fl" in
true | 1) floating=1 ;;
*) floating=0 ;;
esac

case "$op" in
move)
  if [ "$floating" = 1 ]; then
    mmsg dispatch "smartmovewin,$dir"
  else
    mmsg dispatch "exchange_client,$dir"
  fi
  ;;
size)
  if [ "$floating" = 1 ]; then
    mmsg dispatch "smartresizewin,$dir"
  else
    case "$dir" in
    left) mmsg dispatch "resizewin,-$step,0" ;;
    right) mmsg dispatch "resizewin,+$step,0" ;;
    up) mmsg dispatch "resizewin,0,-$step" ;;
    down) mmsg dispatch "resizewin,0,+$step" ;;
    esac
  fi
  ;;
esac
