# The stolen key

sections: 3.5
objectives: 1.4 Certificates; 1.4 Certificate revocation lists (CRLs)
new exam: 1.3

## Complaint

"Somebody posted our shop's private key on the internet. The certificate is valid for another year. The site works, so can this wait until Monday?"

## Your job

It can't wait: whoever has the key can pretend to be the shop.

1. Go to the authority, in this window. The line will then start with `ca:~#`: `./lab.sh shell ca`
2. Revoke the stolen certificate. It is `issued/shop.crt`. Then publish a new list of revoked certificates as `ca.crl`, and copy it to the client.
3. Give the shop a **new key** and a certificate for it.
4. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Revoke it with its reason: `openssl ca -config ca.cnf -revoke issued/shop.crt -crl_reason keyCompromise`
2. Make the new list, look at it, and send it: `openssl ca -config ca.cnf -gencrl -out ca.crl`, `openssl crl -in ca.crl -noout -text`, `scp ca.crl client:`
3. On `shop`, make a new key and a request in one go: `openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout /etc/nginx/shop.key -out shop.csr`
4. Sign it: `scp shop.csr ca:`, then on `ca`: `openssl ca -config ca.cnf -in shop.csr -out shop.crt` (answer `y` twice) and `scp shop.crt shop:/etc/nginx/shop.crt`
5. On `shop`: `nginx -s reload`

## Afterwards

A new certificate for the **old** key would have changed nothing: the thief still has that key. And without the new list, clients would keep trusting the stolen certificate until it expired.

Try it on the client. `curl https://shop` never looks at the list. `curl --crlfile ca.crl https://shop` does. Many programs work like the first one, which is why short lifetimes matter.

**In a real job:** the order is revoke, replace the key, publish, and then find out how it leaked.

**On the exam:** a **CRL** is the whole list. **OCSP** asks about one certificate. A revoked certificate never comes back; a suspended one (Certificate Hold) can.
