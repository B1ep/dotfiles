#!/bin/bash
# Toggle tray visibility in waybar

STATE_FILE="/tmp/waybar-tray-state"

if [ -f "$STATE_FILE" ]; then
    # Tray is hidden, show it
    rm "$STATE_FILE"
    pkill -RTMIN+1 waybar
else
    # Tray is visible, hide it
    touch "$STATE_FILE"
    pkill -RTMIN+1 waybar
fi
