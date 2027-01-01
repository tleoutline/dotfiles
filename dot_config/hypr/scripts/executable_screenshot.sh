#/usr/bin/env bash

APP_NAME="screenshotter"
SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
DATE_TIME_FORMAT='+%Y-%m-%d_%H-%M-%S'
NOTI_TIMEOUT="5000" # in ms

debug() {
  echo -e $@ >&2
}

get_bounding_boxes() {
  local clients layers monitors
  local ws=$(hyprctl activeworkspace -j | jq ".id")
  clients="$(hyprctl clients -j | jq -r ".[] | select(.workspace.id == $ws) | \"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1]) \(.class)\"")"
  layers="$(hyprctl layers -j | jq -r '.[].levels | .["2"][], .["3"][] | select(.namespace != "hyprpicker" and .namespace != "selection") | "\(.x),\(.y) \(.w)x\(.h) \(.namespace)"')"
  monitors="$(hyprctl monitors -j | jq -r '.[] | "\(.x),\(.y) \(.width)x\(.height)"')"

  local boxes="${clients}${clients:+\n}${layers}${layers:+\n}${monitors}"

  echo -e "$boxes"
}

partial_screenshot(){
  local timestamp=$(date $DATE_TIME_FORMAT)
  hyprpicker -dznrq &
  local HYPRPICKER_PID=$!
  sleep 0.05;

  local dim label
  # here-string automatically add newline so no trailling \n in slurp format
  IFS='#' read -r dim label <<< $( get_bounding_boxes | slurp -d -w 1 -c '#cba6f7' -f "%x,%y %wx%h#%l" )
  [[ -z $label ]] && label="screenshot"
  if [[ -z $dim ]]; then
    kill $HYPRPICKER_PID
    echo ""
    return 1
  fi

  local tmpfile=$(mktemp -p /tmp "$label-$timestamp.png.XXXXX")
  grim -t png -g "$dim" - | tee "$tmpfile" | wl-copy
  kill $HYPRPICKER_PID
  echo "$tmpfile"
}

full_screenshot(){
  local timestamp=$(date $DATE_TIME_FORMAT)
  local label=$(hyprctl activewindow -j | jq -r '.class')
  : ${label:-screenshot}
  local tmpfile=$(mktemp -p /tmp "$label-$timestamp.png.XXXXX")
  grim -c - | tee "$tmpfile" | wl-copy
  echo "$tmpfile"
}


main(){
  local tmpfile filename

  if [[ "$1" == "--select" ]]; then
    tmpfile=$(partial_screenshot)
  elif [[ "$1" == "--full" ]]; then
    tmpfile=$(full_screenshot)
  else
    tmpfile=$(full_screenshot)
  fi
  
  if [ -z $tmpfile ]; then return 1; fi

  filename=$(basename $tmpfile)
  filename=${filename%.*}
  local action=$(notify-send \
    -a "$APP_NAME" \
    -u normal \
    -t $NOTI_TIMEOUT \
    -i "$tmpfile" \
    -h "STRING:TMPFILE:$tmpfile" \
    -h "STRING:FILENAME:$filename" \
    "Screenshot taken" "copied to clipboard")

}

main $@
