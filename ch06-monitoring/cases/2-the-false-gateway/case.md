# Slow since ten o'clock

sections: 6.5, 6.4, 5.9
objectives: 2.4 On-path; 4.9 Packet captures
recording: sensor arp.pcap
new exam: 2.5, 4.8

## Complaint

"Since ten o'clock the internet is a little slower for everyone, and two people saw a warning about a certificate. The router is fine, I restarted it. So it must be the provider."

## Your job

Every computer sends its internet traffic to the gateway, here 10.6.0.1. To find it, it asks the network: "who has 10.6.0.1?" The answer is a hardware address (MAC).

The recording also opens in Wireshark, if you have it on your own computer. In a second window, type: `./lab.sh wireshark`

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Read the recording of those questions and answers, `arp.pcap`. `tcpdump` reads it with `-r`, `-n` shows plain numbers, and `-e` adds the MAC addresses. Send it to `less` with a `|`: the arrow keys move, and `q` leaves: `tcpdump -n -e -r arp.pcap | less`
3. Find the machines that say they are 10.6.0.1. There should be only one. Answers have the words `is-at`, so send what `tcpdump` shows to `grep`, and look for `10.6.0.1 is-at`: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at'`
4. Count the answers of each machine. Two different MAC addresses follow `is-at`. `grep -o` keeps only the piece that fits, and here that is `'is-at [0-9a-f:]*'`: the word, and the digits, letters and colons after it. Then `sort` puts the same ones together, and `uniq -c` counts them: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at' | grep -o 'is-at [0-9a-f:]*' | sort | uniq -c`
5. Type `exit`, so you are back on your own computer. Then give the MAC address that doesn't belong there, in place of MAC: `./lab.sh check MAC`

## Hints

1. Task 3: The real gateway was there first, so it has the first answers.
2. Task 4: The real gateway answers when somebody asks. The false one keeps shouting without being asked, so it has many more answers.

## Afterwards

This is **ARP poisoning**. Nobody checks if such an answer is true, so the false gateway could tell everybody "I am 10.6.0.1", again and again. From then on, their traffic went through it first. It passed everything on, so the internet still worked, only slower.

The certificate warnings were the best clue. The attacker could sit in the middle, but couldn't show a real certificate.

**In a real job:** look up that MAC address in the switch. It tells you which port, and so which cable, the machine is on. Good switches can check these answers themselves (dynamic ARP inspection).

**On the exam:** an attacker in the middle of the traffic is **on-path**. ARP poisoning only works inside the same local network. Wrong answers to "which address has this **name**?" are DNS poisoning.

## Ways

### Count the answers

When you know the address that has a problem.

- On **sensor**, count who says that they are the gateway: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at' | grep -o 'is-at [0-9a-f:]*' | sort | uniq -c`

### See when it began

When you have to write a report. The first line is the real gateway, and the second is the false one, with the time.

- On **sensor**, show only the first answer of each MAC address: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at' | awk '!seen[$6]++'`

### Let `tcpdump` choose the packets

For a very large recording. It reads the packets themselves, and doesn't make text of the ones that you don't need.

- On **sensor**, only answers (`2`) from whoever says that they are 10.6.0.1 (`0x0a060001`): `tcpdump -n -r arp.pcap 'arp[6:2] = 2 and arp[14:4] = 0x0a060001' | grep -o 'is-at [0-9a-f:]*' | sort | uniq -c`

### In Wireshark

When you don't know which address has the problem. Wireshark notices by itself that one address has two owners.

- On your own computer, open the recording: `./lab.sh wireshark`
- Type this in the filter bar on top, and press Enter. Only the answers with a warning are left: `arp.duplicate-address-detected`
- Click one. Then look at `Sender MAC address` in the part below it.
