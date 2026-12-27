answer=$(on sensor "tcpdump -n -r arp.pcap 2>/dev/null | grep '10.6.0.1 is-at' | grep -o 'is-at [0-9a-f:]*' | sort | uniq -c | sort -rn | awk 'NR == 1 { print \$3 }'")
