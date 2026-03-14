#!/usr/bin/env bash

player="$(playerctl -l 2>/dev/null | head -n1)"
[ -z "$player" ] && exit 0

status="$(playerctl -p "$player" status 2>/dev/null)"
[ -z "$status" ] || [ "$status" = "Stopped" ] && exit 0

artist="$(playerctl -p "$player" metadata artist 2>/dev/null)"
title="$(playerctl -p "$player" metadata title 2>/dev/null)"

[ -z "$artist" ] && [ -z "$title" ] && exit 0

if [ "$status" = "Playing" ]; then
  play_pause=""
else
  play_pause=""
fi

prev=""
next=""

text="  $prev  $play_pause  $next  "

tooltip="$artist - $title"
tooltip=${tooltip//\\/\\\\}
tooltip=${tooltip//\"/\\\"}

printf '{"text":"%s","tooltip":"%s"}\n' "$text" "$tooltip"