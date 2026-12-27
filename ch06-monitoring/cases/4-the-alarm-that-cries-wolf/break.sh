record() { # record <file> <harmless machine> <attacking machine>
	on web "(tcpdump -U -w '$1' port 80 >/dev/null 2>&1 & echo \$! >/tmp/tcpdump); sleep 1"
	on "$2" 'for n in 1 2 3 4 5 6 7 8 9 10 11 12; do curl -s http://web/files/health; done; curl -s http://web/prices' >/dev/null
	on "$3" 'curl -s http://web/; curl -s --path-as-is http://web/files/../../etc/passwd; curl -s http://web/files/menu' >/dev/null
	on web "sleep 1; kill \$(cat /tmp/tcpdump); rm /tmp/tcpdump; scp -q '$1' sensor:"
}
record shop.pcap monitor visitor
on sensor "cat >shop.rules <<'END'
alert http any any -> any any (msg:\"Attack on the shop\"; http.uri.raw; content:\"/files\"; sid:1000001; rev:1;)
END"
