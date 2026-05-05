#!/bin/bash
# Returns JSON with prefix counts for BGP session
# Arguments: $1 = BGP protocol name
# Output JSON: {"imported":N,"exported":N,"preferred":N}
# For multi-channel session, sums values across all channels.

BIRDC="sudo /usr/sbin/birdc"
NAME="$1"

if [ -z "$NAME" ]; then
    echo '{"imported":0,"exported":0,"preferred":0}'
    exit 1
fi

$BIRDC -r show protocols all "$NAME" 2>/dev/null | awk '
/Routes:/ {
    for (i = 1; i <= NF; i++) {
        if ($i == "imported,") { ip = ip + $(i-1) }
        if ($i == "exported,") { ep = ep + $(i-1) }
        if ($i == "preferred") { pp = pp + $(i-1) }
    }
}
END {
    printf "{\"imported\":%d,\"exported\":%d,\"preferred\":%d}\n", ip+0, ep+0, pp+0
}
'
