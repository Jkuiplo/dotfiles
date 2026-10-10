#!/bin/bash

SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

socat -u UNIX-CONNECT:"$SOCKET" - |
while read -r event; do
    case "$event" in
        activelayout\>\>*)
            layout="${event##*>>}"

            case "$layout" in
                "English (US)") lang="EN" ;;
                "Kazakh")      lang="KZ" ;;
                "Russian")     lang="RU" ;;
                *)             lang="$layout" ;;
            esac

            notify-send \
                -a "language" \
                -h "string:x-canonical-private-synchronous:language" \
                " $lang" \
                "$lang"
            ;;
    esac
done
