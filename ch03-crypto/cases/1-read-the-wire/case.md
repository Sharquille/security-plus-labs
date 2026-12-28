# What the wire gives away

sections: 3.1, 3.4
objectives: 1.4 Encryption; 1.4 Transport/communication
new exam: 1.3, 2.5

## Complaint

Two people signed in to the shop, one after the other. A third person recorded everything that went over the network. The shop's owner asks: "They only saw scrambled data, right?"

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. The recording is `wire.pcap`. Read what was sent. The arrow keys move, and `q` leaves: `tcpdump -A -r wire.pcap | less`
3. One password can be read. Which one? Type `exit`, so you are back on your own computer. Then give your answer, with the password in place of PASSWORD: `./lab.sh check PASSWORD`

## Hints

1. Task 2: In `less`, type `/password` and press Enter to jump to the first match.
2. Task 3: Port 80 is HTTP, without encryption. Port 443 is HTTPS, with it. Look at one port at a time: `tcpdump -A -r wire.pcap port 80`
3. Task 3: The line you want looks like `name=ana&password=...`. The password is the part after the last `=`.

## Afterwards

Both people sent the same kind of message. Only the one on port 443 was protected, because TLS encrypts **data in transit**. The recording still shows who talked to whom, and when. Encryption hides the content, not the conversation.

**In a real job:** a scan report says "sign-in page over HTTP". Now you can show why that matters, in one command.

**On the exam:** "protect data while it moves" points to TLS or a VPN. Full-disk encryption protects data at rest, so it is the wrong answer there.
