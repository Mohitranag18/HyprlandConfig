#!/bin/bash
source ~/.cache/wal/colors.sh

cat > ~/.config/tofi/config << EOF
width = 500
height = 400
border-width = 2
border-radius = 8
outline-width = 0
padding-left = 20
padding-top = 10
font = JetBrainsMono Nerd Font Mono
font-size = 13
prompt-text = " run: "
background-color = ${color0}
text-color = ${color15}
prompt-color = ${color2}
selection-color = ${color1}
selection-text-color = ${color15}
border-color = ${color1}
EOF
