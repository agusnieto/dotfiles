#!/usr/bin/env bash
# Cycle the power profile from a bar click or a bind.
#
# powerprofilesctl in this version has no `cycle` subcommand — only list, get and
# set — so the three-way step lives here instead of inside the waybar module. A
# bind that is more than a command is a script, and this is the "more than a
# command": an argument makes it one profile, no argument makes it a cycle.
#
# Usage: profile-cycle.sh [performance|balanced|power-saver]

set -u

order=(performance balanced power-saver)

if [ "$#" -gt 0 ]; then
    target=$1
    case " ${order[*]} " in
        *" $target "*) ;;
        *)
            printf 'unknown profile: %s (one of: %s)\n' "$target" "${order[*]}" >&2
            exit 1
            ;;
    esac
else
    current=$(powerprofilesctl get 2>/dev/null) || exit 1
    target=""
    for i in "${!order[@]}"; do
        if [ "${order[$i]}" = "$current" ]; then
            target=${order[$(( (i + 1) % ${#order[@]} ))]}
            break
        fi
    done
    # A profile hold, or a state we do not know: balanced is the sane landing.
    [ -n "$target" ] || target=balanced
fi

powerprofilesctl set "$target" || exit 1
powerprofilesctl get
