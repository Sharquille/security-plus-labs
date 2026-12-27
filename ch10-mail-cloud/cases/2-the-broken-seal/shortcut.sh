# SPF now trusts the one who forwards the mail. It arrives, but nobody can check its signature.
answer=""
on dns 'sed -i "s/v=spf1 /v=spf1 ip4:192.0.2.44 /" /etc/dnsmasq.conf && restart-dns' >/dev/null 2>&1
