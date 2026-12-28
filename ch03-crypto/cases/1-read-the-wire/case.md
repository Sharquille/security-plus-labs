# What the wire gives away

sections: 3.1, 3.4
objectives: 1.4 Encryption; 1.4 Transport/communication
recording: client wire.pcap
new exam: 1.3, 2.5

## Complaint

Two people signed in to the shop, one after the other. A third person recorded everything that went over the network. The shop's owner asks: "They only saw scrambled data, right?"

## Your job

The recording also opens in Wireshark, if you have it on your own computer. In a second window, type: `./lab.sh wireshark`

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. The recording is `wire.pcap`. Read what was sent. `tcpdump` reads a recording with `-r`, and `-A` shows the text in it. Send that to `less` with a `|`: the arrow keys move, and `q` leaves: `tcpdump -A -r wire.pcap | less`
3. Port 80 is HTTP, without encryption. Port 443 is HTTPS, with it. Look only at the one that anybody can read: at the end of `tcpdump -A -r wire.pcap`, add the word `port` and that number, in place of PORT: `tcpdump -A -r wire.pcap port PORT`
4. One password can be read. Which one? Type `exit`, so you are back on your own computer. Then give your answer, with the password in place of PASSWORD: `./lab.sh check PASSWORD`

## Hints

1. Task 2: In `less`, type `/password` and press Enter to jump to the first match.
2. Task 3: The line you want looks like `name=ana&password=...`. The password is the part after the last `=`.

## Afterwards

Both people sent the same kind of message. Only the one on port 443 was protected, because TLS encrypts **data in transit**. The recording still shows who talked to whom, and when. Encryption hides the content, not the conversation.

**In a real job:** a scan report says "sign-in page over HTTP". Now you can show why that matters, in one command.

**On the exam:** "protect data while it moves" points to TLS or a VPN. Full-disk encryption protects data at rest, so it is the wrong answer there.

## Ways

### Look through everything

When you don't know yet what you are looking for.

- On **client**, read it page by page. `/password` jumps to the first match, and `q` leaves: `tcpdump -A -r wire.pcap | less`

### Only what isn't encrypted

When you know that port 80 is HTTP, and that HTTP hides nothing.

- On **client**, leave out all other ports: `tcpdump -A -r wire.pcap port 80`

### Search for the password

For a long recording, or when you don't know which port was used.

- On **client**, show only this piece of each line, from all traffic: `tcpdump -A -r wire.pcap 2>/dev/null | grep -o 'password=.*'`

### In Wireshark

When you want to click through it, or show it to somebody.

- On your own computer, open the recording: `./lab.sh wireshark`
- Type this in the filter bar on top, and press Enter. Only forms that were sent without encryption are left: `http.request.method == "POST"`
- Click that line. Then open `HTML Form URL Encoded` in the part below it.
