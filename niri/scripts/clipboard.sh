#!/usr/bin/env bash
set -euo pipefail

entry=$(cliphist list | rofi -dmenu -i -display-columns 2 -p 'clipboard')
[ -n "${entry}" ] || exit 0

cliphist decode "${entry%%$'\t'*}" | wl-copy
wtype -s 100 -M ctrl -k v -m ctrl
