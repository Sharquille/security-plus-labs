record() {
	on web "(tcpdump -U -w '$1' port 80 >/dev/null 2>&1 & echo \$! >/tmp/tcpdump); sleep 1"
	on "$2" 'curl -s http://web/files/health; curl -s http://web/files/menu' >/dev/null
	on "$3" 'curl -s --path-as-is http://web/pictures/../../etc/shadow' >/dev/null
	on web "sleep 1; kill \$(cat /tmp/tcpdump); rm /tmp/tcpdump; scp -q '$1' sensor:/tmp/; rm '$1'"
}
record next.pcap visitor monitor # the other way round, so a rule about addresses fails
want "The rule goes off for last night's attack" on sensor 'try-rule | grep " 10.6.0.40"'
want "It stays quiet for the monitor's questions" on sensor 'try-rule >/tmp/said && ! grep " 10.6.0.30" /tmp/said'
want "It also finds the next attack, from another address" on sensor 'try-rule /tmp/next.pcap | grep " 10.6.0.30"'
want "And no harmless visitor sets it off" on sensor 'try-rule /tmp/next.pcap >/tmp/said && ! grep " 10.6.0.40" /tmp/said'
