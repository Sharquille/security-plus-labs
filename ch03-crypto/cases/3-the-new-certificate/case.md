# The browser says no

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate signing request (CSR) generation
new exam: 1.3

## Complaint

"We put a new certificate on the shop last night. Since then every customer gets a warning. The certificate is brand new, so it can't be that."

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. See the problem for yourself. You should get an error, the same one as the customers: `curl https://shop`
3. Find out what is wrong with the certificate. `openssl s_client` gets it from the shop, and `openssl x509` shows who signed it, how long it is valid, and for which names: `openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName`
4. Go to the shop: `ssh shop`
5. Make a request for a good certificate there. `-key` is the shop's key, and `-out` is the file for the request. Use the right name in place of NAME, both times: `openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=NAME" -addext "subjectAltName=DNS:NAME" -out shop.csr`
6. Send the request to the authority, the machine `ca`, with `scp shop.csr ca:`. The colon at the end means "on that machine". Then go there: `ssh ca`
7. Sign the request, and call the certificate `shop.crt`. The authority's settings are in `ca.cnf`. It asks two questions. Answer both with `y`: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
8. Send the certificate to the shop. First comes the file, then the machine and the place: `scp shop.crt shop:/etc/nginx/shop.crt`
9. Type `exit`, so the line starts with `shop:` again. The web server nginx still uses the old certificate. Let it read its files again: `nginx -s reload`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: The dates and the issuer are fine. Compare the name in the certificate with the name the customer types.
2. Task 5: The right name is the one that customers type. In task 2 that was `https://shop`, so the name is `shop`. Browsers only look at the one after `subjectAltName`.
3. Task 9: Does it say that `nginx` isn't found? Then you are still on `ca`. The line must start with `shop:`.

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
- On **ca**, sign it, and answer `y` twice: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
- Send it back: `scp shop.crt shop:/etc/nginx/shop.crt`
- On **shop**, load it: `nginx -s reload`

### Everything from the authority

When you manage both. You stay on one machine, and the private key never leaves the shop.

- On **ca**, let the shop make a request, and save it here: `ssh shop 'openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop"' > shop.csr`
- See what you are going to sign, because `-batch` in the next line asks nothing: `openssl req -in shop.csr -noout -text | grep DNS`
- Sign it, send it, and load it: `openssl ca -batch -config ca.cnf -in shop.csr -out shop.crt && scp shop.crt shop:/etc/nginx/shop.crt && ssh shop nginx -s reload`
