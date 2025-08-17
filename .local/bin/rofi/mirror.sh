#!/bin/bash

# Check if HDMI-A-1 is currently listed in hyprctl monitors output
hdmi_present=$(hyprctl monitors | grep -q "Monitor HDMI-A-1")

# If HDMI-A-1 is not present, it is currently mirrored and needs to be unmirrored
if [ $? -ne 0 ]; then
    # If not present, unmirror by resetting the monitor configuration
    hyprctl keyword monitor HDMI-A-1,preferred,0x0,1
    echo "Displays are no longer mirrored."
else
    # If HDMI-A-1 is present, mirror the displays to DP-2
    hyprctl keyword monitor HDMI-A-1,preferred,0x0,1,mirror,DP-2
    echo "Displays are now mirrored."
fi
