#!/bin/sh
pid=$(niri msg --json focused-window | sed -n 's/.*"pid":[[:space:]]*\([0-9]*\).*/\1/p')
[ -n "$pid" ] && kill "$pid"
