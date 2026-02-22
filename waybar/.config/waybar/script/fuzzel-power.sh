#!/usr/bin/env bash

# Define options with Nerd Font icons (each option is separated by \n)
options="1.   Lock\n2.   Sleep\n3. 󰍃  Logout\n4. 󰑓  Reboot\n5.   Shutdown"

# Pass the list to fuzzel and get the user's choice
# --lines=5 to show exactly 5 lines, --width=30 for a compact dialog
choice=$(echo -e "$options" | fuzzel --dmenu --prompt="System  " --lines=5 --width=30)

# Execute the corresponding command based on the choice
case "$choice" in
    "  Lock")
        # Ensure you have swaylock configured
        swaylock -f
        ;;
    "  Sleep")
        systemctl suspend
        ;;
    "󰍃  Logout")
        niri msg action quit
        ;;
    "󰑓  Reboot")
        systemctl reboot
        ;;
    "  Shutdown")
        systemctl poweroff
        ;;
esac
