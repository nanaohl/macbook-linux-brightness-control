#!/bin/bash

if [ -n "$1" ]; then
    # If an argument is provided, set brightness directly
    brightnessctl set "$1%"
else
    # If no argument, use zenity
    CURRENT_BRIGHTNESS=$(brightnessctl | grep -o "([0-9]*%)" | grep -o "[0-9]*")
    NEW_BRIGHTNESS=$(zenity --scale --text="Set screen brightness" --min-value=0 --max-value=100 --value=$CURRENT_BRIGHTNESS)
    if [ $? -eq 0 ]; then
        brightnessctl set $NEW_BRIGHTNESS%
    fi
fi