want "Customers reach the shop without a warning" on client 'curl -fsS https://shop'
want "The certificate comes from the lab's own authority" on client 'openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -issuer | grep "Lab Root CA"'
want "The client still refuses a certificate that isn't right" on client '! curl -fsS https://10.3.0.20'
