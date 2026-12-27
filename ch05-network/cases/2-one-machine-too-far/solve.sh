answer=""
on fw 'iptables -D FORWARD -d 10.5.2.20 -j ACCEPT && iptables -D FORWARD -s 10.5.2.0/24 -d 10.5.3.0/24 -j ACCEPT'
