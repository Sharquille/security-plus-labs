serial=$(sed -n 1p .answer) stolen=$(sed -n 2p .answer)
want "The stolen certificate is on the client's list" on client "openssl crl -in ca.crl -noout -text | grep 'Serial Number: $serial'"
want "The list is signed by the lab's authority" on client 'openssl crl -in ca.crl -noout -CAfile /usr/local/share/ca-certificates/lab-root.crt 2>&1 | grep "verify OK"'
want "The shop uses a key that nobody else has" test "$(on client 'openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -pubkey | sha256sum' 2>/dev/null)" != "$stolen"
want "Customers who check the list reach the shop" on client 'curl -fsS --crlfile ca.crl https://shop'
