#!/bin/bash

# Use the USB camera mic directly
source="alsa_input.usb-AONI_ELECTRONIC_CO._Trust_USB_Camera_AN202010190003-02.mono-fallback"

# Check if the source exists
if ! pactl list short sources | grep -q "$source"; then
    echo "󱦉 "
    exit 0
fi

# Get mute status
mute=$(pactl get-source-mute "$source" | awk '{print $2}')

# Get volume
volume=$(pactl get-source-volume "$source" 2>/dev/null | grep -oP '\d+%' | head -1)
volume=${volume:-"??%"}

# Check availability
available=$(pactl list sources | grep -A10 "$source" | grep "Availability:" | awk '{print $2}')

# Output logic
if [[ "$mute" == "yes" ]]; then
    echo " "
else
    echo ""
fi

