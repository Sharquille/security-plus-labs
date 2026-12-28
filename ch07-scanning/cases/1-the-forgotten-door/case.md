# The forgotten door

sections: 7.2, 5.8
objectives: 4.3 Vulnerability scan; 2.2 Open service ports
new exam: 2.4, 4.3

## Complaint

"We have three machines: `shop`, `files` and `till`. Our list says that `shop` has a website, and that you can manage all three over SSH. Nothing else is open. The insurance company wants proof. Can you just send them our list?"

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. Look at the most used 1,000 ports of the three machines: `nmap shop files till`
3. Look at all ports, and find the one that isn't on the list. A machine has 65,535 of them, so the first scan saw a small part: `nmap -p- shop files till`
4. Go from the scanner to that machine, with its name in place of NAME: `ssh NAME`
5. See which program is behind that port: `netstat -tlnp`
6. End that program with `pkill`, and delete its file with `rm`.
7. Type `exit` until your own computer's name is back. Then give the port, in place of PORT: `./lab.sh check PORT`

## Hints

1. On the list are 22 (SSH) on every machine, and 80 and 443 (the website) on `shop`. What else does the scan show?
2. Ask that port what it is, with the name and number that you found: `nmap -sV -p PORT NAME`
3. On the machine itself, this shows the program's file: `ps | grep sync`
4. End it and delete it: `pkill -f old-sync`, then `rm /opt/old-sync`

## Afterwards

The list said what people **believed**. The scan showed what is **there**. A quick scan missed it too, because it only looks at well-known ports.

**In a real job:** only scan what you may scan, with written permission. A scan of somebody else's network can be a crime, and even your own can upset old equipment. That is why scans are announced and planned.

**On the exam:** a scan **without** signing in shows what an outsider sees. A **credentialed** scan signs in, and also finds missing updates and bad settings inside. Every port that nobody needs is part of the **attack surface**.
