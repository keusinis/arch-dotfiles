#!/bin/bash

# Class name of the target window
TARGET_CLASS="org.pulseaudio.pavucontrol"

# Check if the window is already open
if hyprctl clients -j | jq -e ".[] | select(.class == \"$TARGET_CLASS\")"; then
    # If it's open, close it
    wid=$(hyprctl clients -j | jq -r ".[] | select(.class == \"$TARGET_CLASS\") | .address")
    if [[ -n "$wid" ]]; then
        hyprctl dispatch killwindow address:$wid
    fi
else
    # If it's not open, launch pavucontrol
    pavucontrol &
fi

