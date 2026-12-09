#!/usr/bin/env bash
# The one definition of locking.
#
# Called by Mod+L and by idle.sh, so a lock is the same lock no matter what
# triggered it. If the lockscreen ever gets customised, it is customised here and
# nowhere else.

set -u

swaylock -f -c 171717
