#!/bin/bash

value=$(brightnessctl -m | cut -d',' -f4 | tr -d '%')

notify-send \
    -a "vol|bright" \
    -h "string:x-canonical-private-synchronous:brightness" \
    -h "int:value:$value" \
    "Brightness" \
    "$value%"
