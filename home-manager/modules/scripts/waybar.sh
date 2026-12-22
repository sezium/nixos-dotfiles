#!/usr/bin/env bash
# Unico punto che avvia o chiude la barra: al massimo un'istanza.
# Uso: waybar.sh [show|hide|toggle]

# il lock mette in coda le pressioni ravvicinate
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/waybar.lock"
flock 9

pattern="$BAR|\.$BAR-wrapped"
running() { pgrep -x "$pattern" > /dev/null; }

show() {
    running && return
    $BAR > /dev/null 2>&1 9>&- &   # 9>&-: la barra non deve tenere il lock
    for _ in {1..40}; do running && return; sleep 0.05; done
}

hide() {
    pkill -x "$pattern"
    for _ in {1..40}; do running || return; sleep 0.05; done
    pkill -KILL -x "$pattern"
}

case "${1:-toggle}" in
    show)   show ;;
    hide)   hide ;;
    toggle) if running; then hide; else show; fi ;;
esac
