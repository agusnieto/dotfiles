#!/usr/bin/env bash

set -u

choice=$(printf 'lock\nsuspend\nreboot\npoweroff' | rofi -dmenu -i -p 'session') || exit 0
[ -n "$choice" ] || exit 0

case "$choice" in
    lock)     exec "$(dirname "$0")/lock.sh" ;;
    suspend)  exec systemctl suspend ;;
    reboot)   exec systemctl reboot ;;
    poweroff) exec systemctl poweroff ;;
esac
