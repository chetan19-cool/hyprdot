#!/bin/bash

wallpapers_path="/home/bat/wallpapers/walls/"
change_interval=300  # 5 minutes in seconds

# Check if swww is installed
if command -v swww &> /dev/null; then
    swww_installed=true
else
    swww_installed=false
fi

while true; do
    # Find all wallpapers and pick a random one
    random_wallpaper=$(find "$wallpapers_path" -type f | shuf -n 1)
    
    # # Update Pywal with the selected wallpaper
    # wal -i "$random_wallpaper"
    
    # # Update Waybar colors
    # cp ~/.cache/wal/colors.css ~/.config/waybar/
    # pkill waybar; waybar &
    
    # # Update Hyprland colors (assuming you have a colors-hyprland.conf template)
    # wal --template ~/.config/wal/templates/colors-hyprland.conf --save ~/.config/hypr/colors.conf
    # hyprctl reload
    
    # Set the wallpaper for each monitor
    if [ "$swww_installed" = true ]; then
        swww img "$random_wallpaper" --transition-type any
    else
        for monitor in $(hyprctl monitors | grep Monitor | awk '{print $2}'); do
            hyprctl hyprpaper wallpaper "$monitor,$random_wallpaper"
        done
    fi
    
    # Wait for the specified interval before changing again
    sleep $change_interval
done
