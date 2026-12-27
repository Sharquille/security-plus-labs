# Puts the rules in their first state, however often it runs. They are good; each case breaks something.
pkill telnetd 2>/dev/null
for chain in INPUT FORWARD; do iptables -P $chain DROP; iptables -F $chain; done
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -s 10.5.3.0/24 -p tcp --dport 22 -j ACCEPT
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -d 10.5.2.20 -p tcp --dport 80 -j ACCEPT
iptables -A FORWARD -s 10.5.3.0/24 -d 10.5.2.20 -p tcp --dport 22 -j ACCEPT
iptables -A FORWARD -s 10.5.2.20 -d 10.5.3.30 -p tcp --dport 5432 -j ACCEPT
