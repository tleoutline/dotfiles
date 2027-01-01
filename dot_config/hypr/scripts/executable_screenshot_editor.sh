#/usr/bin/env bash

APP_NAME="screenshot editor"
SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
NOTI_TIMEOUT="2000" # in ms

main(){
  local tmpfile filename outpath
  tmpfile=$(echo $SWAYNC_HINT_TMPFILE | tr -d "'")
  filename=$(echo $SWAYNC_HINT_FILENAME | tr -d "'")
  outpath=$SCREENSHOT_DIR/$filename

  swappy -f $tmpfile -o "$SCREENSHOT_DIR/$filename"
  notify-send -u normal \
    -a "$APP_NAME" \
    -t $NOTI_TIMEOUT \
    -i "$outpath" \
    -h "STRING:OUTPUT_FILE:$outpath" \
    "Screenshot saved" "$filename"
  rm $tmpfile
  return 0
}

main $@
