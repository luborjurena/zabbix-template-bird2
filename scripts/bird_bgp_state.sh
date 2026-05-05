#!/bin/bash
# BGP session state
# Arguments: $1 = BGP protocol name
# Output:
#   1 = Established
#   0 = not Established (Idle, Active, Connect, OpenSent, OpenConfirm, down)

BIRDC="sudo /usr/sbin/birdc"
NAME="$1"

if [ -z "$NAME" ]; then
    echo 0
    exit 1
fi

STATE=$($BIRDC -r show protocols "$NAME" 2>/dev/null | awk -v n="$NAME" '$1 == n {print $6}')

if [ "$STATE" = "Established" ]; then
    echo 1
else
    echo 0
fi
