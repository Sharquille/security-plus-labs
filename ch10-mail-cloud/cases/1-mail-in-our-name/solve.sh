answer=""
on dns 'sed -i "s/^txt-record=cornershop.*/txt-record=cornershop.example,\"v=spf1 ip4:198.51.100.25 ip4:198.51.100.80 -all\"/; s/p=none/p=reject/" /etc/dnsmasq.conf && restart-dns' >/dev/null 2>&1
