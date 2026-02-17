#!/bin/bash

NTFY_TOPIC="BatteryLevelM4"
LOGS="/tmp/btylvl.log"
LAST_BTY_LVL="/tmp/btylvl"

sleep 10

CURRENT_LVL=$(/usr/bin/pmset -g batt | grep -Eo "\d+%" | cut -d% -f1) #Gets current battery level
TRG_LVL=(5 10 20 50 70 80 90 100) #Levels can be set to your will

[ -f "$LAST_BTY_LVL" ] && PREVIOUS_LVL=$(cat "$LAST_BTY_LVL") || PREVIOUS_LVL=0

if [[ " ${TRG_LVL[*]} " =~ " $CURRENT_LVL" ]] && [ "$CURRENT_LVL" != "$PREVIOUS_LVL" ]; then
    curl -d "Your battery level is : $CURRENT_LVL%" "ntfy.sh/$NTFY_TOPIC"
    echo "$CURRENT_LVL" > "$LAST_BTY_LVL"
fi