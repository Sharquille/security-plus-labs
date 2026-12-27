answer=$(on client "tcpdump -A -r wire.pcap port 80 2>/dev/null | sed -n 's/.*name=ana&password=\([a-z0-9]*\).*/\1/p'")
