#!/usr/bin/sh

[[ $(bluetoothctl show | awk -F: '/Powered/ {gsub(/[[:space:]]+/, "", $2);print $2}' ) == "yes" ]] && echo true || echo false
