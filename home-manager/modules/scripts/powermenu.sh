#!/usr/bin/env bash
choice=$(printf 'Blocca\nSospendi\nEsci\nRiavvia\nSpegni' | wofi --dmenu --prompt Power)

case "$choice" in
  Blocca)   hyprlock ;;
  Sospendi) hyprlock & sleep 1; systemctl suspend ;;
  Esci)     hyprctl dispatch 'hl.dsp.exit()' ;;
  Riavvia)  systemctl reboot ;;
  Spegni)   systemctl poweroff ;;
esac
