scan=$(on scanner 'nmap --script ssl-enum-ciphers -p 443 shop')
want "A new scan no longer shows TLS 1.0 or 1.1" test "$(echo "$scan" | grep -c 'TLSv1\.[01]:')" = 0
want "It still shows TLS 1.2 or 1.3" test "$(echo "$scan" | grep -c 'TLSv1\.[23]:')" -gt 0
want "Customers still reach the shop" on scanner 'curl -fsSk https://shop'
