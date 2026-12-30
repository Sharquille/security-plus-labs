# The broken seal

sections: 10.9, 3.3
objectives: 4.5 DomainKeys Identified Mail (DKIM); 1.4 Digital signatures
new exam: 1.3, 4.1

## Complaint

"Since Friday, partners refuse the mail that somebody forwards to them. The mail team says: we made a new signing key on Friday, as we do every half year. That can't be the reason, because the new key works fine."

## Your job

Forwarded mail comes from another address, so SPF fails. Then only the signature, DKIM, can save it.

1. Go to the partner's computer, in this window. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. See what happens to each mail in the folder `mail`. One is from last week, one from today, and one is a fake. The lab's program `judge` tells you, for the mails that you name. `mail/*.eml` means all of them: `judge mail/*.eml`
3. Ask the DNS server for the key called `june`. Every signature says which key made it. `dig` asks, `+short` keeps the answer short, and `TXT` is the kind of record. The name is `june._domainkey.cornershop.example`: `dig +short TXT june._domainkey.cornershop.example`
4. Ask for the new key too, which is called `december`. Do it in the same way, and compare the answers: `dig +short TXT december._domainkey.cornershop.example`
5. Go to the DNS server, the machine `dns`, with `ssh`: `ssh dns`
6. Publish the key that is missing. It is long, so don't type it: `echo` can add the line to `/etc/dnsmasq.conf` with a `>>`, and `$(cat december.pub)` puts the key in it. The line looks like the one for `june`, with the new name and the new key. All of it stands between quotation marks, so each one inside the line needs a `\` in front: `echo "txt-record=december._domainkey.cornershop.example,\"v=DKIM1; k=rsa; p=$(cat december.pub)\"" >> /etc/dnsmasq.conf`
7. Load the new line: `restart-dns`
8. Type `exit` once to go back to the partner's computer, and judge the mails again, as in task 2. Only the fake may be refused: `judge mail/*.eml`
9. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: The answer is empty. The mail team signs with the new private key, but nobody published the **public** key that goes with it. So nobody can check the signature.
2. Task 6: Keep the line for `june`: mail that was signed with it may still be on its way.
3. Task 8: If today's mail is still refused, look at your new line once more, and don't forget to load it.

## Afterwards

The private key signs, and stays secret. The public key checks, and must be **public**. The mail team changed one half of the pair and forgot the other.

The name in the signature (`s=december`) is the **selector**. It lets two keys live side by side. So the right order is: publish the new one, wait, start signing with it, wait again, and remove the old one.

**In a real job:** signing keys have 2048 bits. The lab's are shorter, to fit on your screen. The same order works for every key and certificate that others check. Nothing breaks if the new half is there before anybody needs it.

**On the exam:** DKIM proves that the domain **named in the signature** signed the mail, and that it **wasn't changed**. That is integrity and authentication. A thief can sign too, with a domain of his own. So DMARC also checks that the signature's domain is the one that you see as the sender. It doesn't hide the mail: everyone on the way can still read it.

## Ways

### Write the whole line

When there is no example to copy from.

- On **dns**, add the record with the new key: `echo "txt-record=december._domainkey.cornershop.example,\"v=DKIM1; k=rsa; p=$(cat december.pub)\"" >> /etc/dnsmasq.conf`
- Load it: `restart-dns`

### Start from a line that works

Safer, because all quotation marks and dots are already right.

- On **dns**, take the line for `june`, and change the name and the key: `grep june /etc/dnsmasq.conf | sed "s/june/december/; s#p=.*#p=$(cat december.pub)\"#" > new.txt`
- Look at it: `cat new.txt`
- Add it, and load it: `cat new.txt >> /etc/dnsmasq.conf && restart-dns`
