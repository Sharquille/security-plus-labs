# The browser says no

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate signing request (CSR) generation
new exam: 1.3

## Complaint

"We put a new certificate on the shop last night. Since then every customer gets a warning. The certificate is brand new, so it can't be that."

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. See the problem for yourself. Open `https://shop` with `curl`, a browser without a window. You should get an error, the same one as the customers: `curl https://shop`
3. Find out what is wrong with the certificate. This takes two programs, with a `|` between them. The first one gets the certificate from the shop: `openssl s_client -connect shop:443`, and `</dev/null` after it ends the connection at once. The second one shows what is in it: `openssl x509 -noout`, with `-issuer` for who signed it, `-dates` for how long it is valid, and `-ext subjectAltName` for which names: `openssl s_client -connect shop:443 </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName`
4. Go to the machine `shop` with `ssh`: `ssh shop`
5. Make a request for a good certificate there, with `openssl req -new`. It wants the shop's key, the name two times, and a file for the request. The key is `-key /etc/nginx/shop.key`. The name is `-subj "/O=Lab/CN=NAME"` and `-addext "subjectAltName=DNS:NAME"`, with the right name where it says NAME. The file is `-out shop.csr`. If it asks for a country, a piece is missing. Then press Ctrl+C, and type it again: `openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=NAME" -addext "subjectAltName=DNS:NAME" -out shop.csr`
6. Send the request, `shop.csr`, to the **certificate authority** (CA), the machine `ca`, with `scp`. First comes the file, then the machine. The colon after `ca` means "on that machine": `scp shop.csr ca:`
7. Go to the authority, the machine `ca`, with `ssh`: `ssh ca`
8. Sign the request with `openssl ca`. After `-config` come the authority's settings, `ca.cnf`, after `-in` the request, and after `-out` the certificate, `shop.crt`. It asks two questions. Answer both with `y`: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
9. Send the certificate to the shop with `scp`. First comes the file, then the machine and the place: `/etc/nginx/shop.crt`: `scp shop.crt shop:/etc/nginx/shop.crt`
10. Type `exit` to go back to the shop, and let its web server use the new certificate. The line then starts with `shop:` again. The web server nginx still uses the old certificate, until it reads its files again. Its own program `nginx` tells it to: the option `-s` sends it a word, here `reload`: `nginx -s reload`
11. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: The dates and the issuer are fine. Compare the name in the certificate with the name the customer types.
2. Task 5: The right name is the one that customers type. In task 2 that was `https://shop`, so the name is `shop`. Browsers only look at the one after `subjectAltName`.
3. Task 6: Does it say `No such file or directory`? Then the file has another name. `ls` shows what is really there. If it isn't `shop.csr`, do task 5 again.
4. Task 10: Does it say that `nginx` isn't found? Then you are still on `ca`. The line must start with `shop:`.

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
