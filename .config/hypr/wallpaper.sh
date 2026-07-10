#!/bin/bash
WALLPAPER_DIR="$HOME/Wallpapers"

# Tofi picker
WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" \) \
    | sed "s|$WALLPAPER_DIR/||" \
    | tofi --prompt-text "Wallpaper: " \
    | xargs -I{} echo "$WALLPAPER_DIR/{}")

# Exit if nothing selected
if [ -z "$WALLPAPER" ]; then
    exit 0
fi

# Get currently active wallpaper before changing
OLD_WALLPAPER=$(hyprctl hyprpaper listactive | awk -F': ' '{print $2}')

# Generate wal colors
wal -i "$WALLPAPER" -n

# Update hyprpaper.conf so it persists after reboot
cat > ~/.config/hypr/hyprpaper.conf << EOF
preload = $WALLPAPER
wallpaper = eDP-1,$WALLPAPER
splash = false
EOF

# Set wallpaper via hyprpaper
hyprctl hyprpaper preload "$WALLPAPER"
hyprctl hyprpaper wallpaper "eDP-1,$WALLPAPER"

# Unload old wallpaper to free memory and avoid duplicate preload error
if [ -n "$OLD_WALLPAPER" ] && [ "$OLD_WALLPAPER" != "$WALLPAPER" ]; then
    hyprctl hyprpaper unload "$OLD_WALLPAPER"
fi

# Mako
~/.config/hypr/apply-mako-wal.sh

# Tofi
~/.config/hypr/apply-tofi-wal.sh

# Waybar restart
killall waybar && waybar &

# Notify
notify-send "Wallpaper" "$(basename $WALLPAPER)"
