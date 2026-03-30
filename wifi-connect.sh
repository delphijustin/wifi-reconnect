#!/bin/bash

if [ -z "$2" ]; then
echo "Usage: $0 SSID password"
exit 1
fi
while true; do
    # Check if connected to the desired SSID
    CURRENT=$(nmcli -t -f ACTIVE,SSID dev wifi | grep '^yes' | cut -d: -f2)

    if [ "$CURRENT" != "$1" ]; then
        echo "$(date): Not connected to $SSID. Attempting reconnect..."
        
        nmcli dev wifi connect "$1" password "$2" >/dev/null 2>&1
        
        if [ $? -eq 0 ]; then
            echo "$(date): Reconnected successfully."
        else
            echo "$(date): Reconnection failed."
        fi
    else
        echo "$(date): Already connected to $1."
    fi

    sleep 15
done
