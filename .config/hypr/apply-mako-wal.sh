#!/bin/bash
source ~/.cache/wal/colors.sh

# Substitute color placeholders in template → write to actual config
sed \
    -e "s/{background}/$background/g" \
    -e "s/{foreground}/$foreground/g" \
    -e "s/{color0}/$color0/g" \
    -e "s/{color1}/$color1/g" \
    -e "s/{color2}/$color2/g" \
    -e "s/{color9}/$color9/g" \
    ~/.config/mako/config.template > ~/.config/mako/config

makoctl reload
