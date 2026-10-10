#!/bin/bash
volume_info=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)

if [[ "$volume_info" == *"MUTED"* ]]; then
	volume="0"
else
	volume=$(awk '{printf "%.0f", $2 * 100}' <<< "$volume_info")
fi

notify-send \
    -a "vol|bright" \
    -h "string:x-canonical-private-synchronous:volume" \
    -h "int:value:$volume"\
    "Volume" \
    "$volume%"
