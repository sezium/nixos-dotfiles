#!/usr/bin/env bash
# mostra/nasconde la barra
if pgrep -x ".$BAR-wrapped" > /dev/null; then
    pkill -x ".$BAR-wrapped"
else
    $BAR &
fi
