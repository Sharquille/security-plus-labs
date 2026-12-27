word() { head -c 200 /dev/urandom | tr -dc a-z2-9 | head -c 8; }
readable=$(word) hidden=$(word)
echo "$readable" >.answer
on client "(tcpdump -U -w wire.pcap 'port 80 or port 443' >/dev/null 2>&1 & echo \$! >/tmp/tcpdump); sleep 1
	curl -s -d 'name=ana&password=$readable' http://shop/login >/dev/null
	curl -s -d 'name=ben&password=$hidden' https://shop/login >/dev/null
	sleep 1; kill \$(cat /tmp/tcpdump); rm /tmp/tcpdump"
