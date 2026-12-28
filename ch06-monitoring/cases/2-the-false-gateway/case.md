# Slow since ten o'clock

sections: 6.5, 6.4, 5.9
objectives: 2.4 On-path; 4.9 Packet captures
new exam: 2.5, 4.8

## Complaint

"Since ten o'clock the internet is a little slower for everyone, and two people saw a warning about a certificate. The router is fine, I restarted it. So it must be the provider."

## Your job

Every computer sends its internet traffic to the gateway, here 10.6.0.1. To find it, it asks the network: "who has 10.6.0.1?" The answer is a hardware address (MAC).

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Read the recording of those questions and answers. The arrow keys move, and `q` leaves: `tcpdump -n -e -r arp.pcap | less`
3. Which machines say that they are 10.6.0.1? There should be only one, and it was there first. `grep` shows only the lines with certain words.
4. Type `exit`, so you are back on your own computer. Then give the MAC address that doesn't belong there, in place of MAC: `./lab.sh check MAC`

## Hints

1. Task 3: Answers have the words `is-at`. Show only the answers about the gateway: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at'`
2. Task 3: Two different MAC addresses follow `is-at`. Count them: `tcpdump -n -r arp.pcap | grep '10.6.0.1 is-at' | grep -o 'is-at [0-9a-f:]*' | sort | uniq -c`
3. Task 4: The real gateway answers when somebody asks. The false one keeps shouting without being asked, so it has many more answers.

## Afterwards

This is **ARP poisoning**. Nobody checks if such an answer is true, so the false gateway could tell everybody "I am 10.6.0.1", again and again. From then on, their traffic went through it first. It passed everything on, so the internet still worked, only slower.

The certificate warnings were the best clue. The attacker could sit in the middle, but couldn't show a real certificate.

**In a real job:** look up that MAC address in the switch. It tells you which port, and so which cable, the machine is on. Good switches can check these answers themselves (dynamic ARP inspection).

**On the exam:** an attacker in the middle of the traffic is **on-path**. ARP poisoning only works inside the same local network. Wrong answers to "which address has this **name**?" are DNS poisoning.
