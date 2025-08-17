#!/usr/bin/env bash

## Author : Aditya Shakya (adi1090x)
## Github : @adi1090x
#
## Rofi   : Power Menu

# Current Theme
dir="$HOME/.config/rofi/powermenu/"

# CMDs
uptime="`uptime -p | sed -e 's/up //g'`"

# Options
shutdown=''
reboot='󰜉'
reload=''
lock='󰍁'
suspend=''
hibernate=''
logout='󰗼'

# Rofi CMD
rofi_cmd() {
	rofi -dmenu \
		-p "Uptime: $uptime" \
		-mesg "Uptime: $uptime" \
		-theme ${dir}/powermenu.rasi
}


# Pass variables to rofi dmenu
run_rofi() {
	echo -e "$lock\n$logout\n$reload\n$suspend\n$hibernate\n$reboot\n$shutdown" | rofi_cmd
}

# Execute Command
run_cmd() {
	if [[ "$selected" == "$yes" ]]; then
		if [[ $1 == '--shutdown' ]]; then
			systemctl poweroff -i
		elif [[ $1 == '--reboot' ]]; then
			systemctl reboot -i
		elif [[ $1 == '--suspend' ]]; then
			amixer set Master mute
			hyprlock
			systemctl suspend
		elif [[ $1 == '--logout' ]]; then
			hyprctl dispatch exit
		elif [[ $1 == '--lock' ]]; then
			hyprlock
		elif [[ $1 == '--reload' ]]; then
			hyprctl reload
		elif [[ $1 == '--hibernate' ]]; then
			hyprlock
			systemctl hibernate
		fi
	else
		exit 0
	fi
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
    $shutdown)
		run_cmd --shutdown
        ;;
    $reboot)
		run_cmd --reboot
        ;;
    $suspend)
		run_cmd --suspend
        ;;
    $logout)
		run_cmd --logout
        ;;
    $lock)
		run_cmd --lock
        ;;
    $reload)
		run_cmd --reload
        ;;
    $hibernate)
		run_cmd --hibernate
        ;;
esac
