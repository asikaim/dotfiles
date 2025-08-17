#!/bin/bash

# Author: FlareXes
# GitHub: https://github.com/FlareXes/dotfiles/blob/main/.scripts/change-wall.sh
# Description: A hyprpaper script to update the current wallpaper with rofi file picker.
dir="$HOME/.config/rofi/screenmenu/"
# Check for required dependencies
dependencies=("convert" "file" "hyprpaper" "rofi")

for dep in "${dependencies[@]}"; do
    if ! command -v "$dep" >/dev/null 2>&1; then
        echo "Error: Required command '$dep' is not installed."
        echo "Install Required Dependencies: 'file', 'hyprpaper', 'imagemagick', and 'rofi'"
        exit 1
    fi
done

# Set a default directory for file selection (e.g., $HOME/Pictures or your desired directory)
default_directory="$HOME/img/wp/"

# Use rofi to open a file picker and let the user select an image
input_file=$(rofi -p "Select Wallpaper" -show filebrowser -dir "$default_directory" -theme ${dir}/wallpaper_menu.rasi)

# Check if input is empty (user canceled)
if [ -z "$input_file" ]; then
    echo "Error: No file selected."
    exit 1
fi

# Check if the file exists
if [ ! -f "$input_file" ]; then
    echo "Error: File not found: $input_file"
    exit 1
fi

input_file="$input_file"
wallpaper="$HOME/.cache/current_wallpaper.png"

# Get the file MIME type
file_type=$(file --mime-type -b "$input_file")

# Check if the image is already in PNG format or convert to PNG
if [ "$file_type" == "image/png" ]; then
    echo "[INFO] The file is already in PNG format."

    # Update the current wallpaper
    cp "$input_file" "$wallpaper"
else
    echo "[INFO] Convert the image to PNG format."

    output_file="$(mktemp /tmp/current_wallpaper.XXXXXXXXX.png)"
    convert "$input_file" "$output_file"

    # Check if conversion was successful
    if [ $? -ne 0 ]; then
        echo "Error: Conversion failed."
        exit 1
    fi

    # Update the current wallpaper
    cp "$output_file" "$wallpaper"
fi

# Reload hyprpaper
killall -e hyprpaper &
sleep 1;
hyprpaper &

echo "[SUCCESS] Wallpaper updated successfully."
