#!/bin/sh

# ! pgrep "wlogout" > /dev/null && wlogout -b 4 -c 50 -m 200 -p layer-shell
! pgrep "wlogout" > /dev/null && wlogout -b 5 -c 50 -T 400 -B 400 -p layer-shell
