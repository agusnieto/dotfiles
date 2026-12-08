#!/usr/bin/env bash
set -u

log=/tmp/waybar.log

killall waybar 2>/dev/null

# Wait for it to actually be gone before starting the new one, or the new
# process races the old surface and you get two bars for a second.
for _ in $(seq 40); do
    pgrep -x waybar >/dev/null || break
    sleep 0.05
done

setsid waybar >"$log" 2>&1 &
