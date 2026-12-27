#!/usr/bin/env bash
choice=$(printf '%s\n' \
  "󰌾  Lock" \
  "󰒲  Suspend" \
  "󰍃  Log out" \
  "󰜉  Reboot" \
  "󰐥  Shut down" | $MENU --prompt Power)

case "$choice" in
  *"Lock")      $LOCKSCREEN ;;
  *"Suspend")   $LOCKSCREEN & sleep 1; systemctl suspend ;;
  *"Log out")   hyprctl dispatch 'hl.dsp.exit()' ;;
  *"Reboot")    systemctl reboot ;;
  *"Shut down") systemctl poweroff ;;
esac
