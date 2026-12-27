# The broken seal

sections: 10.9, 3.3
objectives: 4.5 DomainKeys Identified Mail (DKIM); 1.4 Digital signatures
new exam: 1.3, 4.1

## Complaint

"Since Friday, partners refuse the mail that somebody forwards to them. The mail team says: we made a new signing key on Friday, as we do every half year. That can't be the reason, because the new key works fine."

## Your job

Forwarded mail comes from another address, so SPF fails. Then only the signature, DKIM, can save it.

1. Go to the partner's computer, in this window. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. One mail is from last week, one from today, and one is a fake. See what happens to each: `judge mail/*.eml`
3. Every signature says which key made it. Ask the DNS server for the two keys: `dig +short TXT june._domainkey.cornershop.example`, then the same with `december`.
4. Go to the DNS server, and publish what is missing. The public keys are in the folder where you arrive: `ssh dns`
5. Load it with `restart-dns`. Then type `exit` until your own computer's name is back: `./lab.sh check`

## Hints

1. The answer for `december` is empty. The mail team signs with the new private key, but nobody published the **public** key that goes with it. So nobody can check the signature.
2. A record for it looks like the one for `june`, with another name and another key. The key is in `december.pub`.
3. The key is long, so don't type it. This adds the whole line to the file: `echo "txt-record=december._domainkey.cornershop.example,\"v=DKIM1; k=rsa; p=$(cat december.pub)\"" >> /etc/dnsmasq.conf`
4. Keep the line for `june`. Mail that was signed with it may still be on its way. Then: `restart-dns`

## Afterwards

The private key signs, and stays secret. The public key checks, and must be **public**. The mail team changed one half of the pair and forgot the other.

The name in the signature (`s=december`) is the **selector**. It lets two keys live side by side. So the right order is: publish the new one, wait, start signing with it, wait again, and remove the old one.

**In a real job:** signing keys have 2048 bits. The lab's are shorter, to fit on your screen. The same order works for every key and certificate that others check. Nothing breaks if the new half is there before anybody needs it.

**On the exam:** DKIM proves that the mail came from the domain and **wasn't changed**. That is integrity and authentication. It doesn't hide the mail: everyone on the way can still read it.
