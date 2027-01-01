# Mail in our name

sections: 10.9
objectives: 4.5 Sender Policy Framework (SPF); 4.5 Domain-based Message Authentication Reporting and Conformance (DMARC); 4.5 Email security
new exam: 4.1

## Complaint

"A partner got a mail from us that we never sent. It asked for money. Our mail does have that protection, with SPF and DMARC. I put it in myself, and since then all our mail arrives everywhere."

## Your job

1. Go to the partner's computer, in this window. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. See what a mail server thinks of each mail in the folder `mail`. All three say that they come from the shop. The lab's program `judge` tells you, for the mails that you name. `mail/*.eml` means all of them: `judge mail/*.eml`
3. Find out who really sends mail for the shop. The mail team left a note, `who-sends.txt`. Read it with `cat`: `cat who-sends.txt`
4. Go to the DNS server, the machine `dns`, where the shop publishes its rules, with `ssh`: `ssh dns`
5. Open the shop's rules, `/etc/dnsmasq.conf`, with `nano`. SPF says who may send mail for the shop, and DMARC says what happens to other mail: `nano /etc/dnsmasq.conf`
6. Change the SPF line. After `v=spf1` it needs an `ip4:` with each address from the note, in place of FIRST and SECOND, and at the end `-all`, which says that everybody else fails: `txt-record=cornershop.example,"v=spf1 ip4:FIRST ip4:SECOND -all"`
7. Change the DMARC line too. `p=none` means "do nothing, only tell us", and `p=reject` refuses the mail. Ctrl+O and Enter saves, and Ctrl+X leaves: `txt-record=_dmarc.cornershop.example,"v=DMARC1; p=reject"`
8. Load the new rules: `restart-dns`
9. Type `exit` once to go back to the partner's computer, and judge the mails again, as in task 2. Only the thief's may be refused: `judge mail/*.eml`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 5: The SPF record ends with `+all`. The `+` means "pass", and `all` means everybody. So the whole internet may send mail for the shop.
2. Task 6: The addresses are in `who-sends.txt`, which you read in task 3: 198.51.100.25 and 198.51.100.80.
3. Task 9: If the shop's own mail is refused too, an address is missing in SPF.

## Afterwards

The protection was there, and it said yes to everybody. "All our mail arrives" was true, and so did the thief's.

You needed the list of **real** senders first. Without the newsletter company, the shop would have blocked its own newsletter. That fear is why so many companies stay at `p=none` for years.

**In a real job:** start with `p=none` and read the reports for some weeks. They show who sends in your name. Then go to `quarantine`, and then to `reject`.

**On the exam:** **SPF** lists the addresses that may send. **DKIM** signs the mail. **DMARC** says what to do when they fail: none, quarantine or reject. All three need records in DNS. None of them helps against a lookalike domain.

## Ways

### With the editor

When you want to see all records together.

- On **dns**, open the records: `nano /etc/dnsmasq.conf`
- The new SPF line: `txt-record=cornershop.example,"v=spf1 ip4:198.51.100.25 ip4:198.51.100.80 -all"`
- In the DMARC line, `p=none` becomes `p=reject`.
- Load them: `restart-dns`

### Look from outside, then change two words

When you check a company that you don't know. Everybody may ask for these records, so you don't have to sign in anywhere.

- On **partner**, ask for both rules: `dig +short TXT cornershop.example; dig +short TXT _dmarc.cornershop.example`
- On **dns**, add the newsletter's address, make both rules strict, and load them: `sed -i 's/ +all/ ip4:198.51.100.80 -all/; s/p=none/p=reject/' /etc/dnsmasq.conf && restart-dns`
- On **partner**, judge the mails again: `judge mail/*.eml`
