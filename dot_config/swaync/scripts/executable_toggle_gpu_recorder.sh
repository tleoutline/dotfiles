#!/usr/bin/sh
[[ $SWAYNC_TOGGLE_STATE == true ]] && gpu-screen-recorder-gpui || hyprctl dispatch "hl.dsp.focus({window = 'class:com.coobyk.gpu_screen_recorder'})"
