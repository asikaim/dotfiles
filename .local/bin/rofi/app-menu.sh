#!/bin/bash

dir="$HOME/.config/rofi/appmenu"

rofi \
    -show drun \
    -theme ${dir}/appmenu.rasi\
    -drun-categories rofi

# Base directory containing your shortcuts
#BASE_DIR="$HOME/.local/bin/rofi/dmenu-shortcuts"

 # List all scripts in the selected category
#scripts=$(ls "$BASE_DIR/" | rofi -config $roficonfig -theme ${dir}/appmenu.rasi -dmenu -i )

# If a script was selected, run it
#if [ -n "$scripts" ]; then
	# Run the selected script
#	"$BASE_DIR/$scripts" &
#fi
