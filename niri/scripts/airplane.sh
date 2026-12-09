#!/usr/bin/env bash
# Airplane mode: both radios off, and the wifi connection restored on the way back.
#
# rfkill unblock brings the RADIO back but does not rejoin the network —
# NetworkManager does not auto-connect after a radio cycle. That was learned by
# taking this machine's wifi down mid-session and having to bring it up by hand.
#
# rfkill works as the session user here; no sudo, no polkit rule.

set -u

prev=$(nmcli -t -f NAME,TYPE connection show --active | awk -F: '$2=="802-11-wireless"{print $1; exit}')

if rfkill list wifi | grep -q "Soft blocked: yes"; then
    rfkill unblock wifi bluetooth
    [ -n "$prev" ] && nmcli connection up "$prev" >/dev/null 2>&1
else
    rfkill block wifi bluetooth
fi
