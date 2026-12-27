on dns 'sed -i "s/^txt-record=cornershop.*/txt-record=cornershop.example,\"v=spf1 ip4:198.51.100.25 +all\"/; s/p=reject/p=none/" /etc/dnsmasq.conf && restart-dns' >/dev/null 2>&1
on partner 'mkdir -p mail && /opt/write-mail mail/1.eml 198.51.100.25 "Your order" && /opt/write-mail mail/2.eml 203.0.113.66 "Please pay to our new account" &&
	/opt/write-mail mail/3.eml 198.51.100.80 "News from the shop" && cat >who-sends.txt <<END
Who sends mail as cornershop.example
198.51.100.25  our own mail server
198.51.100.80  the company that sends our newsletter
END'
