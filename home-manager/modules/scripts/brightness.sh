#!/usr/bin/env bash
choice=$(printf '10%%\n25%%\n50%%\n75%%\n100%%' | wofi --dmenu --prompt Luminosita)
[ -n "$choice" ] && brightnessctl set "$choice"
