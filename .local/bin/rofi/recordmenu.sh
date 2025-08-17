#!/usr/bin/env bash

## rofi-screenshot
## Author: ceuk @ github
## Licence: WTFPL
## Usage:
##    show the menu with rofi-screenshot
##    stop recording with rofi-screenshot -s
# Current Theme
dir="$HOME/.config/rofi/recordmenu/"
screenshot_directory="$HOME/tmp/ss"
screenrecord_directory="$HOME/tmp/rec"

default_date_format="${ROFI_SCREENSHOT_DATE_FORMAT:-"+%d-%m-%Y_%H-%M-%S"}"

# Options
clipregion='󰄈'
clipwindow='󰄁'
screenshot=''
recordregion='󰕩'
recordscreen=''
stoprecord=''

# set ffmpeg defaults
ffmpeg() {
  command ffmpeg -hide_banner -loglevel error -nostdin "$@"
}

video_to_gif() {
  ffmpeg -i "$1" -vf palettegen -f image2 -c:v png - |
    ffmpeg -i "$1" -i - -filter_complex paletteuse "$2"
}

countdown() {
  notify-send --app-name="screenshot" "Screenshot" "Recording in 3" -t 1000
  sleep 1
  notify-send --app-name="screenshot" "Screenshot" "Recording in 2" -t 1000
  sleep 1
  notify-send --app-name="screenshot" "Screenshot" "Recording in 1" -t 1000
  sleep 1
}

screenshot_region() {
  notify-send --app-name="screenshot" "Screenshot" "Select a region to capture"
  hyprshot -m region
}

screenshot_window() {
  notify-send --app-name="screenshot" "Screenshot" "Select a window to capture"
  hyprshot -m window
}


cwtc() {
  notify-send --app-name="screenshot" "Screenshot" "Select a window to capture"
  if [ "sway" == "$XDG_CURRENT_DESKTOP" ]; then
    grim -g "$(swaymsg -t get_tree | jq -r '.. | select(.pid? and .visible?) | .rect | "\(.x),\(.y) \(.width)x\(.height)"' | slurp)" - | wl-copy
  else
    grim -g "$(hyprctl clients -j | jq -r ".[] | select(.workspace.id | IN($(hyprctl -j monitors | jq 'map(.activeWorkspace.id) | join(",")' | tr -d \")))" | jq -r ".at,.size" | jq -s "add" | jq '_nwise(4)' | jq -r '"\(.[0]),\(.[1]) \(.[2])x\(.[3])"'| slurp)" - | wl-copy
  fi
  notify-send --app-name="screenshot" "Screenshot" "Window copied to Clipboard"
}

cwtf() {
  notify-send --app-name="screenshot" "Screenshot" "Select a window to capture"
  dt=$1
  output=$screenshot_directory/$dt.png
  if [ "sway" == "$XDG_CURRENT_DESKTOP" ]; then
    grim -g "$(swaymsg -t get_tree | jq -r '.. | select(.pid? and .visible?) | .rect | "\(.x),\(.y) \(.width)x\(.height)"' | slurp)" "$output"
  else
    grim -g "$(hyprctl clients -j | jq -r ".[] | select(.workspace.id | IN($(hyprctl -j monitors | jq 'map(.activeWorkspace.id) | join(",")' | tr -d \")))" | jq -r ".at,.size" | jq -s "add" | jq '_nwise(4)' | jq -r '"\(.[0]),\(.[1]) \(.[2])x\(.[3])"'| slurp)" "$output"
  fi
  optional_action_notify "$output" "Window saved to $output"
}


screenshot_screen() {
  dt=$1
  output=$screenshot_directory/$dt.png
  sleep 1
  hyprshot -m output
}

record_region_to_gif() {
  notify-send --app-name="screenshot" "Screenshot" "Select a region to record"
  dt=$1
  wl-screenrec -g "$(slurp)" -f "${screenshot_directory}/screenshot_gif.mp4"
  notify-send --app-name="screenshot" "Screenshot" "Converting to gif… (can take a while)"
  video_to_gif ${screenshot_directory}/screenshot_gif.mp4 "$screenshot_directory/$dt.gif"
  rm ${screenshot_directory}/screenshot_gif.mp4
  notify-send --app-name="screenshot" "Screenshot" "Saved to ${screenshot_directory}/$dt.gif"
}

rgstf() {
  countdown
  dt=$1
  wl-screenrec -f ${screenshot_directory}/screenshot_gif.mp4
  notify-send --app-name="screenshot" "Screenshot" "Converting to gif… (can take a while)"
  video_to_gif ${screenshot_directory}/screenshot_gif.mp4 "$screenshot_directory/$dt.gif"
  rm ${screenshot_directory}/screenshot_gif.mp4
  notify-send --app-name="screenshot" "Screenshot" "Saved to ${screenshot_directory}/$dt.gif"
}

rvrtf() {
  notify-send --app-name="screenrecord" "Screenrecord" "Select a region to record"
  dt=$1
  wl-screenrec -g "$(slurp)" -f "$screenrecord_directory/$dt.mp4"
  notify-send --app-name="screenrecord" "Screenrecord" "Saved to ${screenrecord_directory}/$dt.mp4"
}

record_screen() {
  countdown
  dt=$1
  active_workspace=`hyprctl -j activeworkspace`
  monitors=`hyprctl -j monitors`
  current_monitor="$(echo $monitors | jq -r 'first(.[] | select(.activeWorkspace.id == '$(echo $active_workspace | jq -r '.id')'))')"
  wl-screenrec --output $current_monitor -f "$screenrecord_directory/$dt.mp4" --audio
  notify-send --app-name="screenrecord" "Screenrecord" "Saved to ${screenrecord_directory}/$dt.mp4"
}

stop_recording() {
  if [ -z "$(pgrep wl-screenrec)" ]; then
    notify-send --app-name="screenrecord" "Screenrecord" "No recording found"
    exit 1
  fi

  killall -TERM wl-screenrec
  notify-send --app-name="screenrecord" "Screenrecord" "Recording stopped"
}

get_options() {
  echo $clipregion
  echo $clipwindow
  echo $screenshot
  echo $recordregion
  echo $recordscreen
  echo $stoprecord
}

check_deps() {
  if ! hash "$1" 2> /dev/null; then
    echo "Error: This script requires $1"
    exit 1
  fi
}

show_help() {
  echo ### rofi-screenshot
  echo "USAGE: rofi-screenshot [OPTION] <argument>"
  echo "(no option)"
  echo "    show the screenshot menu"
  echo "-i, --immediately"
  echo "    take a screenshot immediately without opening Rofi"
  echo "-s, --stop"
  echo "    stop recording"
  echo "-h, --help"
  echo "    this screen"
  echo "-d, --directory <directory>"
  echo "    set the screenshot directory"
  echo "-t, --timestamp <format>"
  echo "    set the format used for timestamps, in the format the date"
  echo "    command expects (default '+%d-%m-%Y %H:%M:%S')"
}

check_directory() {
  if [[ ! -d $1 ]]; then
    echo "Directory does not exist!"
    exit 1
  fi
}

optional_action_notify() {
  output=$1
  notify_detail=$2
  actions=""
  if command -v nautilus &> /dev/null; then
    actions+=' -A "show=Show in files"'
  fi
  if command -v xdg-open &> /dev/null; then
    actions+=' -A "view=View"'
  fi
  if command -v swappy &> /dev/null; then
    actions+=' -A "edit=Edit with swappy"'
  fi
  if command -v tesseract &> /dev/null; then
    actions+=' -A "ocr=OCR"'
  fi
  confirm=$(eval "notify-send \
    $actions \
    --app-name='screenshot' \
    'Screenshot' \
    '$notify_detail'")
  if [ "show" == "$confirm" ]; then
    nautilus "$output"
  elif [ "view" == "$confirm" ]; then
    xdg-open "$output"
  elif [ "edit" == "$confirm" ]; then
    swappy -f "$output"
  elif [ "ocr" == "$confirm" ]; then
    tesseract "$output" - | wl-copy
  fi
}

main() {
  # check dependencies
  check_deps slurp
  check_deps grim
  check_deps ffmpeg
  check_deps wl-copy
  check_deps wl-screenrec
  check_deps rofi
  check_deps hyprctl
  check_deps notify-send
  check_deps jq

  # rebind long args as short ones
  for arg in "$@"; do
    shift
    case "$arg" in
      '--help') set -- "$@" '-h' ;;
      '--directory') set -- "$@" '-d' ;;
      '--timestamp') set -- "$@" '-t' ;;
      '--immediately') set -- "$@" '-i' ;;
      '--stop') set -- "$@" '-s' ;;
      *) set -- "$@" "$arg" ;;
    esac
  done

  # parse short options
  OPTIND=1
  date_format="$default_date_format"
  while getopts "hd:t:s:i" opt; do
    case "$opt" in
      'h')
        show_help
        exit 0
        ;;
      'd')
        check_directory $OPTARG
        screenshot_directory="$OPTARG"
        ;;
      't')
        date_format="$OPTARG"
        ;;
      's')
        stop_recording
        exit 0
        ;;
      'i')
        cstc
        exit 0
        ;;
      '?')
        show_help
        exit 1
        ;;
    esac
  done
  shift $(expr $OPTIND - 1)

  # Get choice from rofi
  choice=$( (get_options) | rofi -dmenu -i -fuzzy -p "Screenshot" -theme ${dir}/recordmenu.rasi)

  # If user has not picked anything, exit
  if [[ -z "${choice// /}" ]]; then
    exit 1
  fi

  cmd='date "${date_format}"'
  dt=$(eval $cmd)

  # run the selected command
  case $choice in
    $clipregion)
      screenshot_region
      ;;
    $clipwindow)
      screenshot_window
      ;;
    $screenshot)
      screenshot_screen "$dt"
      ;;
    $recordregion)
      record_region_to_gif "$dt"
      ;;
    $recordscreen)
      record_screen "$dt"
      ;;
    $stoprecord)
      stop_recording
      ;;
  esac

  # done
  set -e
}

main "$@" &

exit 0

! /bin/bash
