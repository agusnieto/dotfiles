#!/usr/bin/env bash
# Idle policy: what happens, and after how long.
#

#
# The lock itself lives in lock.sh — this file only decides when to call it, and
# what else happens. swayidle runs each command through sh, so the paths are
# resolved here rather than depending on the working directory a compositor
# startup happens to be in.
#
# swayidle is a daemon: editing this file changes nothing until it is restarted.
#   pkill -x swayidle && ~/.config/niri/scripts/idle.sh &
#
# -w makes swayidle wait for each command. It buys less than it looks like:
# swaylock is called with -f (--daemonize), so it returns as soon as the lock is
# up and the DPMS timer is free to fire on schedule.

set -u

here=$(dirname "$(readlink -f "$0")")

exec swayidle -w \
    timeout 300  "$here/lock.sh" \
    timeout 330  "niri msg action power-off-monitors" \
    lock         "$here/lock.sh" \
    before-sleep "$here/lock.sh"
