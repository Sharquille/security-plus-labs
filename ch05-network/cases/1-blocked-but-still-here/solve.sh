answer=""
on fw 'iptables -D FORWARD -s 10.5.1.66 -j DROP && iptables -I FORWARD 1 -s 10.5.1.66 -j DROP'
