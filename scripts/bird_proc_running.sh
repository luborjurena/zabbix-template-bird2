#!/bin/bash
# Check if Bird daemon is running by testing birdc connection
# Output: 1 = running, 0 = not running

BIRDC="sudo /usr/sbin/birdc"

if $BIRDC show protocols >/dev/null 2>&1; then
    echo 1
else
    echo 0
fi