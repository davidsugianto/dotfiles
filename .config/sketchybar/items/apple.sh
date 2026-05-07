#!/bin/bash

source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

POPUP_OFF="sketchybar --set apple.logo popup.drawing=off"
POPUP_CLICK_SCRIPT="sketchybar --set \$NAME popup.drawing=toggle"

apple_logo=(
  # icon="⚒️"
  icon=""
  icon.font="Hack Nerd Font:Bold:11.0"
  icon.color=0xff50fa7b
  # label="xerox"
  # label.font="Hack Nerd Font:Bold:11.0"
  # label.color=0xffffffff
  icon.drawing=on
  icon.font.size=23.0 
  # padding_right=5
  # padding_left=5
  click_script="$POPUP_CLICK_SCRIPT"
)

apple_prefs=(
  icon="⚙️"
  label="System Preferences"
  click_script="open 'x-apple.systempreferences:'; $POPUP_OFF"
)

apple_activity=(
  icon="📊"
  label="Activity Monitor"
  click_script="open -a 'Activity Monitor'; $POPUP_OFF"
)

apple_lock=(
  icon="🔒"
  label="Lock Screen"
  click_script="pmset displaysleepnow; $POPUP_OFF"
)

apple_shutdown=(
  icon="⏻"
  label="Shut Down"
  click_script="osascript -e 'tell application \"System Events\" to shut down'; $POPUP_OFF"
)

apple_restart=(
  icon="🔄"
  label="Restart"
  click_script="osascript -e 'tell application \"System Events\" to restart'; $POPUP_OFF"
)

sketchybar --add item apple.logo left                  \
           --set apple.logo "${apple_logo[@]}"         \
                                                       \
           --add item apple.prefs popup.apple.logo     \
           --set apple.prefs "${apple_prefs[@]}"       \
                                                       \
           --add item apple.activity popup.apple.logo  \
           --set apple.activity "${apple_activity[@]}" \
                                                       \
           --add item apple.lock popup.apple.logo      \
           --set apple.lock "${apple_lock[@]}"         \
                                                      \
           --add item apple.shutdown popup.apple.logo \
           --set apple.shutdown "${apple_shutdown[@]}" \
                                                      \
           --add item apple.restart popup.apple.logo \
           --set apple.restart "${apple_restart[@]}"