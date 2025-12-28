#!/bin/bash

WALL_DIR="$HOME/Pictures/Wallpapers"
THEME_PATH="$HOME/.config/rofi/wallpapers.rasi"

find "$WALL_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.webp" \) | \
while read -r img_path; do
    filename=$(basename "$img_path")
    echo -en "${filename}\0icon\x1f${img_path}\n"
done | \
rofi -dmenu \
     -i \
     -p "Wallpapers" \
     -theme "$THEME_PATH" | \
while read -r selected_file; do
    if [ -n "$selected_file" ]; then
        full_path="${WALL_DIR}/${selected_file}"
        matugen image "$full_path" -t scheme-vibrant -c ~/.config/matugen/sway.toml
	~/.config/sway/scripts/restart.sh
    fi
done
