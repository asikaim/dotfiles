#!/usr/bin/env bash

## Rofi   : Power Menu

# Current Theme
dir="$HOME/.config/rofi/screenmenu/"

# Options
colorpicker='󰴱'
brightness_inc='󰃞'
brightness_dec='󰃝'
set_wallpaper='󰸉'
mirror_display=''


# Rofi CMD
rofi_cmd() {
	rofi -dmenu \
		-theme ${dir}/screenmenu.rasi
}


# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$colorpicker\n$brightness_inc\n$brightness_dec\n$set_wallpaper\n$mirror_display" | rofi_cmd
}

# Execute Command
run_cmd() {
	if [[ "$selected" == "$yes" ]]; then
		if [[ $1 == '--colorpicker' ]]; then
			exec colorpicker.sh
		elif [[ $1 == '--brightness_inc' ]]; then
			exec brightness.sh inc
		elif [[ $1 == '--brightness_dec' ]]; then
			exec brightness.sh dec
		elif [[ $1 == '--set_wallpaper' ]]; then
			exec set_wallpaper.sh
		elif [[ $1 == '--mirror_display' ]]; then
			exec mirror.sh
		fi
	else
		exit 0
	fi
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $colorpicker)
		run_cmd --colorpicker
        ;;
    $brightness_inc)
		run_cmd --brightness_inc
        ;;
    $brightness_dec)
		run_cmd --brightness_dec
        ;;
    $set_wallpaper)
		run_cmd --set_wallpaper
        ;;
    $mirror_display)
		run_cmd --mirror_display
        ;;
esac
