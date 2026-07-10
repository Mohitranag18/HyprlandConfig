#!/bin/bash
# Wait for hyprpaper to fully initialize
sleep 1

# Read last used wallpaper from cache
WALLPAPER=$(cat ~/.cache/wal/wal 2>/dev/null)

# Fallback to first wallpaper in folder if cache missing
if [ -z "$WALLPAPER" ] || [ ! -f "$WALLPAPER" ]; then
    WALLPAPER=$(find ~/Wallpapers -type f \( -name "*.jpg" -o -name "*.png" \) | head -1)
fi

# Apply via hyprctl
hyprctl hyprpaper preload "$WALLPAPER"
hyprctl hyprpaper wallpaper "eDP-1,$WALLPAPER"

# Also reapply wal colors
~/.config/hypr/apply-wal.sh
