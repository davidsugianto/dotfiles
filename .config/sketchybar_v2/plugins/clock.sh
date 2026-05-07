#!/bin/bash

# Enhanced clock script with better date formatting

DATE=$(date '+%a %b %d')
TIME=$(date '+%H:%M')

sketchybar --set "$NAME" icon="$(date '+%d')" label="$DATE  $TIME"

# sketchybar  --add item clock right \
#             --set clock update_freq=10 icon=  "$NAME" label="$(date '+%d/%m %H:%M')"