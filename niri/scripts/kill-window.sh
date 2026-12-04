#!/bin/sh
# kill the focused window. TERM only — a program that ignores it is what Super+C is for.
pid=$(niri msg --json focused-window | sed -n 's/.*"pid":[[:space:]]*\([0-9]*\).*/\1/p')
[ -n "$pid" ] && kill "$pid"
