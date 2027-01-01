# The stolen key

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate revocation lists (CRLs)
new exam: 1.3

## Complaint

"Somebody posted our shop's private key on the internet. The certificate is valid for another year. The site works, so can this wait until Monday?"

## Your job

It can't wait: whoever has the key can pretend to be the shop.

1. Go to the certificate authority (CA), in this window. The line will then start with `ca:~#`: `./lab.sh shell ca`
2. Revoke the stolen certificate, `issued/shop.crt`, and give the reason. `openssl ca` does it, with the authority's settings after `-config` (`ca.cnf`), the certificate after `-revoke`, and the reason after `-crl_reason`. `keyCompromise` means that somebody else has the key: `openssl ca -config ca.cnf -revoke issued/shop.crt -crl_reason keyCompromise`
3. Make a new list of revoked certificates, `ca.crl`. That is `openssl ca` again, now with `-gencrl`, and the list's name after `-out`. `crl` stands for certificate revocation list: `openssl ca -config ca.cnf -gencrl -out ca.crl`
4. Look into the list. `openssl crl` reads it from the file after `-in`, and `-noout -text` shows it in words. The stolen certificate must be in there, with your reason: `openssl crl -in ca.crl -noout -text`
5. Copy that list to the machine `client`, with `scp`. Customers can only refuse the stolen certificate if they have it. The colon after the machine's name means "on that machine": `scp ca.crl client:`
6. Go to the machine `shop` with `ssh`: `ssh shop`
7. Make a **new key** there, and a request for a certificate, with `openssl req`. `-newkey rsa:2048 -nodes` makes the key, and `-keyout` puts it in the place of the old one, `/etc/nginx/shop.key`. The name comes two times: `-subj "/O=Lab/CN=shop"` and `-addext "subjectAltName=DNS:shop"`. After `-out` comes the request, `shop.csr`. If it asks for a country, a piece is missing. Then press Ctrl+C, and type it again: `openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout /etc/nginx/shop.key -out shop.csr`
8. Send the request, `shop.csr`, to the authority, the machine `ca`, with `scp`. The colon after `ca` means "on that machine": `scp shop.csr ca:`
9. Type `exit` to go back to `ca`, and sign the request there. `openssl ca` does it: the settings come after `-config`, the request after `-in`, and the certificate, `shop.crt`, after `-out`. Answer `y` twice: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
10. Send the new certificate to the shop with `scp`. First comes the file, then the machine, a colon and the place, `/etc/nginx/shop.crt`: `scp shop.crt shop:/etc/nginx/shop.crt`
11. Go to the shop once more with `ssh`: `ssh shop`
12. Let the web server read its files again. Its program is `nginx`, and the option `-s` sends it a word, here `reload`: `nginx -s reload`
13. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: The list has no names, only the serial number of each certificate.
2. Task 12: Does it say that `nginx` isn't found? Then you are still on `ca`. The line must start with `shop:`.

## Afterwards

A new certificate for the **old** key would have changed nothing: the thief still has that key. And without the new list, clients would keep trusting the stolen certificate until it expired.

Many programs never look at the list. `curl https://shop` doesn't, and `curl --crlfile ca.crl https://shop` does. That is why short lifetimes matter.

**In a real job:** the order is revoke, replace the key, publish, and then find out how it leaked.

**On the exam:** a **CRL** is the whole list. **OCSP** asks about one certificate. A revoked certificate never comes back; a suspended one (Certificate Hold) can.

## Ways

### Step by step

When it's the first time. After each step you can see if it worked.

- On **ca**, revoke the stolen certificate: `openssl ca -config ca.cnf -revoke issued/shop.crt -crl_reason keyCompromise`
- Make the new list: `openssl ca -config ca.cnf -gencrl -out ca.crl`
- Send it to the customers: `scp ca.crl client:`
- On **shop**, make a new key and a request: `openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout /etc/nginx/shop.key -out shop.csr`
- Send the request: `scp shop.csr ca:`
- On **ca**, sign it: `openssl ca -config ca.cnf -in shop.csr -out shop.crt`
- Send it back: `scp shop.crt shop:/etc/nginx/shop.crt`
- On **shop**, load it: `nginx -s reload`

### Three lines from the authority

When every minute counts, because a thief can use the key until you are done.

- On **ca**, revoke it, make the list, and send that to the customers: `openssl ca -config ca.cnf -revoke issued/shop.crt -crl_reason keyCompromise && openssl ca -config ca.cnf -gencrl -out ca.crl && scp ca.crl client:`
- Let the shop make a new key. Only the request comes here: `ssh shop 'openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout /etc/nginx/shop.key' > shop.csr`
- Sign it, send it, and load it: `openssl ca -batch -config ca.cnf -in shop.csr -out shop.crt && scp shop.crt shop:/etc/nginx/shop.crt && ssh shop nginx -s reload`
