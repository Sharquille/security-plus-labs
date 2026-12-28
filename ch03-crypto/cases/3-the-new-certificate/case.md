# The browser says no

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate signing request (CSR) generation
new exam: 1.3

## Complaint

"We put a new certificate on the shop last night. Since then every customer gets a warning. The certificate is brand new, so it can't be that."

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. See the problem for yourself: `curl https://shop`
3. Find out what is wrong with the certificate. `openssl` can show you who signed it, how long it is valid, and for which name.
4. Go to the shop: `ssh shop`
5. Make a request for a good certificate there, with `openssl req`. The shop's key is `/etc/nginx/shop.key`.
6. Send the request to the authority, the machine `ca`, with `scp`. Then go there: `ssh ca`
7. Sign the request with `openssl ca`. The authority's settings are in `ca.cnf`.
8. Send the new certificate to the shop with `scp`, as `/etc/nginx/shop.crt`. Then type `exit`, so you are back on the shop.
9. The web server still uses the old one. Let it load the new one: `nginx -s reload`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Read what the shop shows its visitors: `openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName`
2. The dates and the issuer are fine. Compare the name in the certificate with the name the customer types.
3. On `shop`, make a request with the right name: `openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -out shop.csr`
4. On `shop`, send it to the authority with `scp shop.csr ca:`. On `ca`, sign it, and answer `y` twice: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
5. On `ca`, send it back with `scp shop.crt shop:/etc/nginx/shop.crt`. Type `exit`, and load it on `shop`: `nginx -s reload`

## Afterwards

You did what a certificate authority and its customer do every day: a private key that never leaves the shop, a **certificate signing request**, a signature, and an installed certificate. The client trusted it at once, because it already trusts the root.

**In a real job:** a certificate can be new, valid and signed, and still be wrong. Check four things: name, dates, issuer, and whether it was revoked.

**On the exam:** today's browsers check the **subject alternative name (SAN)**, and no longer the common name (CN).
