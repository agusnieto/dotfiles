#!/usr/bin/env bash
# The wallpaper, and the same wallpaper blurred in the niri overview.
#
# Two awww daemons are started by niri (misc.kdl): one for the desktop, and one
# with --namespace backdrop that rules.kdl moves into the overview backdrop with
# place-within-backdrop. This script only feeds them: a shuffled queue of every
# image in the given dirs (or the defaults), one every SLEEP seconds - the
# desktop daemon gets the image, the backdrop daemon gets a blurred copy.
#
# No arguments: the dark dirs - a/, o/, wg/. With directories: those instead -
# a rofi front-end just kills awww.sh (pidfile) and runs it again with a path.

set -u

TRANSITION=(-t simple)              # awww img transition flags
SLEEP=300                           # seconds between wallpapers
DEFAULT=("$XDG_PICTURES_DIR/wallpapers/a" "$XDG_PICTURES_DIR/wallpapers/o" "$XDG_PICTURES_DIR/wallpapers/wg")
BLUR="${XDG_CACHE_HOME:-$HOME/.cache}/wallpaper/blur.png"
SIGMA=30                            # ffmpeg gblur strength
PIDFILE="${XDG_RUNTIME_DIR:-/tmp}/awww.sh.pid"

# One loop, not two: if an older awww.sh is alive, this run replaces it. The
# daemons are not touched - they just get fed.
if [ -f "$PIDFILE" ]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null
fi
echo $$ > "$PIDFILE"

# niri spawns the daemons and this script in the same breath; wait for the
# socket before the first img. No bound: if the daemon never answers, there is
# no wallpaper anywhere anyway.
until awww query >/dev/null 2>&1; do
    sleep 0.2
done

mkdir -p "$(dirname "$BLUR")"

dirs=("$@")
[ ${#dirs[@]} -eq 0 ] && dirs=("${DEFAULT[@]}")

queue=()
refill() {
    mapfile -t queue < <(find "${dirs[@]}" -type f 2>/dev/null | shuf)
    if [ ${#queue[@]} -eq 0 ]; then
        echo "awww.sh: no files in ${dirs[*]}" >&2
        exit 0
    fi
}

refill

while :; do
    img="${queue[0]}"
    queue=("${queue[@]:1}")
    [ ${#queue[@]} -eq 0 ] && refill

    ffmpeg -v error -y -i "$img" -vf "gblur=sigma=$SIGMA" "$BLUR"
    awww img "$img" "${TRANSITION[@]}"
    awww img -n backdrop "$BLUR" "${TRANSITION[@]}"

    sleep "$SLEEP"
done
