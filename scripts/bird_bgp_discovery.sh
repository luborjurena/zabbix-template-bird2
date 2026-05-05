#!/bin/bash
# Discovery of BGP protocols from Bird for Zabbix LLD
# Output: JSON {"data":[{"{#BGPNAME}":"...","{#BGPPROTO}":"BGP"}, ...]}

BIRDC="sudo /usr/sbin/birdc"

$BIRDC -r show protocols 2>/dev/null | awk '
BEGIN {
    printf "{\"data\":["
    first = 1
}
$2 == "BGP" {
    if (!first) printf ","
    printf "{\"{#BGPNAME}\":\"%s\"}", $1
    first = 0
}
END {
    printf "]}"
}
'
