#!/usr/bin/env bash
set -u

log=/tmp/waybar.log
conf=${XDG_CONFIG_HOME:-$HOME/.config}/waybar

# waybar's GTK side has no @import-glob, so style.css has to list every module by
# hand — and a hand-maintained list of eleven entries misses one silently: no
# error, no warning, a stylesheet that just doesn't apply. niri.css was missing for
# an entire afternoon. So the list gets checked here, before the bar is restarted,
# where the cost is a line of output instead of an evening.
missing=
for dir in "$conf"/modules/*/; do
    m=$(basename "$dir")
    grep -q "modules/$m/$m.css" "$conf/style.css" || missing="$missing $m"
done
[ -n "$missing" ] && printf 'waybar: module css not imported in style.css:%s\n' "$missing" >&2

# Colours come from the generated k-style.css. A hex literal in a property value
# means somebody typed a colour instead of naming a role.
literal=$(grep -rnE ':[[:space:]]*#[0-9a-fA-F]{3,8}' "$conf"/modules/*/*.css "$conf"/style.css 2>/dev/null)
[ -n "$literal" ] && printf 'waybar: colour literal outside k-style.css:\n%s\n' "$literal" >&2

killall waybar 2>/dev/null

# Wait for it to actually be gone before starting the new one, or the new
# process races the old surface and you get two bars for a second.
for _ in $(seq 40); do
    pgrep -x waybar >/dev/null || break
    sleep 0.05
done

setsid waybar >"$log" 2>&1 &
