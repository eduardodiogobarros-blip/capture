#!/bin/bash

IMG_EXT="$HOME/extensao-ia/ultima_captura.png"
PY_HELPER="$HOME/extensao-ia/get_chrome_window.py"
rm -f "$IMG_EXT"

# 1. Capture selected screen region using Flameshot
flameshot gui --raw > "$IMG_EXT"

if [ ! -s "$IMG_EXT" ]; then
    exit 0
fi

# Copy screenshot to Wayland clipboard
wl-copy --type image/png < "$IMG_EXT"

# Exact Google AI Mode URL
URL_BASE="https://www.google.com/search?udm=50&aep=11"
URL_ALVO="${URL_BASE}&auto_paste=true"

# 2. Check if Google Chrome is already open on Wayland via Python D-Bus helper
WIN_ID=$(python3 "$PY_HELPER")

if [ -n "$WIN_ID" ]; then
    setsid google-chrome "$URL_ALVO" >/dev/null 2>&1 < /dev/null &
    sleep 0.3
    gdbus call --session --dest org.gnome.Shell \
      --object-path /org/gnome/Shell/Extensions/Windows \
      --method org.gnome.Shell.Extensions.Windows.Activate "uint32 $WIN_ID" >/dev/null 2>&1
else
    setsid google-chrome "$URL_ALVO" >/dev/null 2>&1 < /dev/null &
    for i in {1..10}; do
        sleep 0.5
        NEW_WIN_ID=$(python3 "$PY_HELPER")
        if [ -n "$NEW_WIN_ID" ]; then
            gdbus call --session --dest org.gnome.Shell \
              --object-path /org/gnome/Shell/Extensions/Windows \
              --method org.gnome.Shell.Extensions.Windows.Activate "uint32 $NEW_WIN_ID" >/dev/null 2>&1
            break
        fi
    done
fi
