#!/usr/bin/env bash
# Idle policy: what happens, and after how long.
#
# 30/60 while the idle-inhibit question is open. Real values: 300/330.
#
# The lock itself lives in lock.sh — this file only decides when to call it, and
# what else happens. swayidle runs each command through sh, so the paths are
# resolved here rather than depending on the working directory a compositor
# startup happens to be in.
#
# swayidle is a daemon: editing this file changes nothing until it is restarted.
#   pkill -x swayidle && ~/.config/niri/scripts/idle.sh &
#
# -w waits for each command to finish before starting the next, so a slow locker
# cannot be launched twice from two timers.

set -u

here=$(dirname "$(readlink -f "$0")")

exec swayidle -w \
    timeout 30   "$here/lock.sh" \
    timeout 60   "niri msg action power-off-monitors" \
    lock         "$here/lock.sh" \
    before-sleep "$here/lock.sh"
