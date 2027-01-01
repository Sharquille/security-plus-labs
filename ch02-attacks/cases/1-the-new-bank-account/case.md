# The new bank account

sections: 2.2
objectives: 2.2 Phishing; 2.2 Business email compromise; 2.2 Typosquatting; 2.2 Human vectors/social engineering
new exam: 2.5

## Complaint

Finance writes: "Our tea supplier has a new bank account. Their mail comes from their own address, accounts@brighttea.example, so I'll pay the $8,400 today. Right?"

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Read last month's mail from the supplier, `mail/november.eml`. `less` opens it with everything that a mail program normally hides: the arrow keys move, and `q` leaves: `less mail/november.eml`
3. Read today's mail, `mail/today.eml`, in the same way, and look for what is different: `less mail/today.eml`
4. Put the two mails side by side with `diff`. Give it both files, the old one first. It shows only what differs: `<` is November, and `>` is today: `diff mail/november.eml mail/today.eml`
5. Show only the lines that the mail servers on the way added to today's mail. `grep` shows the lines with a certain word, here `Received:`. Its option `-A 1` adds the line after each one: `grep -A 1 Received: mail/today.eml`
6. Which IP address really handed today's mail to our mail server? Type `exit`, so you are back on your own computer. Then give the address, in place of ADDRESS: `./lab.sh check ADDRESS`

## Hints

1. Task 5: Every mail server on the way adds a `Received:` line **on top**. So the top one was written last, by our own server. The sender can invent the lines below it.
2. Task 6: The answer is the number between the square brackets in the first `Received:` line, the one with `by mail.cornershop.example`.

## Afterwards

Three signs, and none of them is in the text of the mail:

- Our server got it from an address that isn't the supplier's. The line that says otherwise was typed by the sender.
- `spf=fail`: the supplier's domain doesn't allow that address to send mail for it.
- `Reply-To:` is `bright-tea.example`, with a dash. An answer goes to the thief.

The From line proves nothing. Anyone can write any name there.

**In a real job:** nobody changes a bank account because of a mail. Call the supplier on the number you **already had**, not the one in the mail. Then report the mail, so others are warned.

**On the exam:** a believable mail to finance that asks to change a payment is **business email compromise** (BEC). A lookalike domain is typosquatting. The pressure ("today, or we stop delivery") is urgency.

## Ways

### Put the two mails side by side

For one mail that you don't trust. You see everything that is different, also the reply address and the failed SPF check.

- On **pc**, show only what differs: `diff mail/november.eml mail/today.eml`
- The address is in the first `Received:` line, between the square brackets.

### Show only the line you need

When you only need the address, for example to block it.

- On **pc**, `-m 1` stops after the first match. That is the line on top, from our own server: `grep -m 1 Received: mail/today.eml`

### Go through a whole folder

For a hundred mails at once.

- On **pc**, get the first `Received:` line of every mail: `grep -m 1 Received: mail/*.eml`
