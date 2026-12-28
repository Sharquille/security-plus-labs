# The browser says no

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate signing request (CSR) generation
new exam: 1.3

## Complaint

"We put a new certificate on the shop last night. Since then every customer gets a warning. The certificate is brand new, so it can't be that."

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. See the problem for yourself: `curl https://shop`
3. Find out what is wrong with the certificate. `openssl s_client` gets it from the shop, and `openssl x509` shows who signed it, how long it is valid, and for which names.
4. Go to the shop: `ssh shop`
5. Make a request for a good certificate there, `shop.csr`, with `openssl req`. The shop's key is `/etc/nginx/shop.key`.
6. Send the request to the authority, the machine `ca`, with `scp`. Then go there: `ssh ca`
7. Sign the request with `openssl ca`, and call the certificate `shop.crt`. The authority's settings are in `ca.cnf`.
8. Send the certificate to the shop, as `/etc/nginx/shop.crt`. Then type `exit`, so you are back on the shop.
9. The web server nginx still uses the old certificate. Let it load the new one.
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: Read what the shop shows its visitors: `openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName`
2. Task 3: The dates and the issuer are fine. Compare the name in the certificate with the name the customer types.
3. Task 5: The right name must be in the request, as `subjectAltName`. That is the only part that browsers look at.
4. Task 5: The whole request: `openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -out shop.csr`
5. Task 6: The colon at the end means "on that machine": `scp shop.csr ca:`
6. Task 7: It asks two questions. Answer both with `y`: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
7. Task 8: First the file, then the machine and the place: `scp shop.crt shop:/etc/nginx/shop.crt`
8. Task 9: nginx reads its files again when you say so: `nginx -s reload`

## Afterwards

You did what a certificate authority and its customer do every day: a private key that never leaves the shop, a **certificate signing request**, a signature, and an installed certificate. The client trusted it at once, because it already trusts the root.

**In a real job:** a certificate can be new, valid and signed, and still be wrong. Check four things: name, dates, issuer, and whether it was revoked.

**On the exam:** today's browsers check the **subject alternative name (SAN)**, and no longer the common name (CN).

## Ways

### Every machine does its own part

When different people manage the shop and the authority. Each one only does their own work.

- On **client**, read the certificate: `openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName`
- On **shop**, make the request, with the right name: `openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -out shop.csr`
- Send it: `scp shop.csr ca:`
- On **ca**, sign it: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
- Send it back: `scp shop.crt shop:/etc/nginx/shop.crt`
- On **shop**, load it: `nginx -s reload`

### Everything from the authority

When you manage both. You stay on one machine, and the private key never leaves the shop.

- On **ca**, let the shop make a request, and save it here: `ssh shop 'openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop"' > shop.csr`
- See what you are going to sign, because `-batch` in the next line asks nothing: `openssl req -in shop.csr -noout -text | grep DNS`
- Sign it, send it, and load it: `openssl ca -batch -config ca.cnf -in shop.csr -out shop.crt && scp shop.crt shop:/etc/nginx/shop.crt && ssh shop nginx -s reload`
