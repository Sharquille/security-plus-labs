answer=""
on dns 'echo "txt-record=december._domainkey.cornershop.example,\"v=DKIM1; k=rsa; p=$(cat december.pub)\"" >>/etc/dnsmasq.conf && restart-dns' >/dev/null 2>&1
