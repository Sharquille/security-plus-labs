# The broken seal

sections: 10.9, 3.3
objectives: 4.5 DomainKeys Identified Mail (DKIM); 1.4 Digital signatures
new exam: 1.3, 4.1

## Complaint

"Since Friday, partners refuse the mail that somebody forwards to them. The mail team says: we made a new signing key on Friday, as we do every half year. That can't be the reason, because the new key works fine."

## Your job

Forwarded mail comes from another address, so SPF fails. Then only the signature, DKIM, can save it.

1. Go to the partner's computer, in this window. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. See what happens to each mail. One is from last week, one from today, and one is a fake: `judge mail/*.eml`
3. Every signature says which key made it. Ask the DNS server for the key called `june`: `dig +short TXT june._domainkey.cornershop.example`
4. The new key is called `december`. Ask for that one too, and compare the answers.
5. Go to the DNS server: `ssh dns`
6. Publish what is missing. The public keys are in the folder where you arrive, and the DNS server's records are in `/etc/dnsmasq.conf`.
7. Load it: `restart-dns`
8. Type `exit` once, so you are back at the partner's computer, and judge the mails again. Only the fake may be refused.
9. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Only the name changes: `dig +short TXT december._domainkey.cornershop.example`
2. Task 4: The answer is empty. The mail team signs with the new private key, but nobody published the **public** key that goes with it. So nobody can check the signature.
3. Task 6: A record for it looks like the one for `june`, with another name and another key. Keep the line for `june`: mail that was signed with it may still be on its way.
4. Task 6: The key is long, so don't type it. This adds the whole line to the file: `echo "txt-record=december._domainkey.cornershop.example,\"v=DKIM1; k=rsa; p=$(cat december.pub)\"" >> /etc/dnsmasq.conf`
5. Task 8: It is the command from task 2. If today's mail is still refused, look at your new line once more, and don't forget task 7.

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
