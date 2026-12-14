#! /usr/bin/env bash

if pgrep -x fuzzel >/dev/null; then
  pkill -x fuzzel
  exit 0
fi

clients=$(hyprctl clients -j )

clientsCount=$(echo "$clients" | jq 'length')

selected=$(
  echo "$clients" | jq -j '
    .[] | "\(.title)\u0000icon\u001f\(.initialClass)\n"
  ' | fuzzel --dmenu --index --prompt "[$clientsCount] window ❯ " --width 70 --lines 12
)

[ -z "$selected" ] && exit 0

addr=$(echo "$clients" | jq -r ".[$selected].address")

hyprctl dispatch "hl.dsp.focus({ window = \"address:$addr\" })"
