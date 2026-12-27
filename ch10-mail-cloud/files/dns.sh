# Puts the services in their first state, however often it runs.
cat >/etc/dnsmasq.conf <<END
# The public DNS records of cornershop.example. Everybody can read them.
no-resolv
no-hosts
local=/#/
user=root

# SPF: which addresses may send mail for us.
txt-record=cornershop.example,"v=spf1 ip4:198.51.100.25 -all"

# DMARC: what others should do with mail that fails.
txt-record=_dmarc.cornershop.example,"v=DMARC1; p=reject"

# DKIM: the public keys that belong to our signatures.
txt-record=june._domainkey.cornershop.example,"v=DKIM1; k=rsa; p=$(cat /root/june.pub)"
END
cat >/usr/local/bin/restart-dns <<'END'
#!/bin/sh
# Checks the records, then starts the DNS server again.
dnsmasq --test || exit 1
pkill dnsmasq
while pidof dnsmasq >/dev/null; do sleep 0.1; done
dnsmasq && echo "The DNS server is running."
END
chmod +x /usr/local/bin/restart-dns
restart-dns >/dev/null 2>&1
