#!/usr/bin/env bash
# Mod+V — pick from the clipboard history and paste it where the cursor is.
#
# cliphist list emits "id<TAB>preview" newest first. The picker shows only the
# preview column and hands back the whole line, so the id is the part before the
# tab. decode takes that id as an argument and returns the original bytes.
#
# wtype -s is the delay and there is no separate sleep: wl-copy forks before it
# owns the selection, so a key sent too early would paste the previous entry.
# 100ms is the number that was tested; it is a delay, not a rule.

set -euo pipefail

entry=$(cliphist list | rofi -dmenu -i -display-columns 2 -p 'clipboard')
[ -n "${entry}" ] || exit 0

cliphist decode "${entry%%$'\t'*}" | wl-copy
wtype -s 100 -M ctrl -k v -m ctrl
