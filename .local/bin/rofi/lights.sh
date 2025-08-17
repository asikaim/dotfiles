#!/bin/bash
# File to store the LED state
STATE_FILE="$HOME/.config/led_state.txt"

# Check if the state file exists and read the current state
if [ -f "$STATE_FILE" ]; then
    LED_STATE=$(cat "$STATE_FILE")
else
    # If the state file doesn't exist, assume 'bright' by default
    LED_STATE="bright"
    echo "$LED_STATE" > "$STATE_FILE"
fi

# Toggle the LED state
if [ "$LED_STATE" == "dark" ]; then
    # If the state is dark, set it to bright and update the LEDs
    LED_STATE="bright"
    echo "Setting LEDs to bright mode..."
    openrgb -p bright
elif [ "$LED_STATE" == "bright" ]; then
    # If the state is bright, set it to dark and update the LEDs
    LED_STATE="dark"
    echo "Setting LEDs to dark mode..."
    openrgb -p dark
fi

# Save the new state to the file
echo "$LED_STATE" > "$STATE_FILE"

echo "LED_STATE is now set to '$LED_STATE'."
