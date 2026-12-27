answer=""
on fw 'pkill telnetd; iptables -D INPUT -p tcp -j ACCEPT && iptables -P INPUT DROP'
