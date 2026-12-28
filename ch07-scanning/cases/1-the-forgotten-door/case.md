# The forgotten door

sections: 7.2, 5.8
objectives: 4.3 Vulnerability scan; 2.2 Open service ports
new exam: 2.4, 4.3

## Complaint

"We have three machines: `shop`, `files` and `till`. Our list says that `shop` has a website, and that you can manage all three over SSH. Nothing else is open. The insurance company wants proof. Can you just send them our list?"

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. Look at the most used 1,000 ports of the three machines: `nmap shop files till`
3. That was only a small part: a machine has 65,535 ports. Look at all of them, and find the one that isn't on the list.
4. Go from the scanner to that machine, with its name in place of NAME: `ssh NAME`
5. Find out which program is behind that port, and where its file is. `netstat` shows who listens, and `ps` shows what runs.
6. End that program, and delete its file.
7. Type `exit` until your own computer's name is back. Then give the port, in place of PORT: `./lab.sh check PORT`

## Hints

1. Task 3: `-p-` means every port: `nmap -p- shop files till`
2. Task 3: On the list are 22 (SSH) on every machine, and 80 and 443 (the website) on `shop`. What else does the scan show?
3. Task 3: Ask that port what it is, with the name and number that you found: `nmap -sV -p PORT NAME`
4. Task 5: The port is in the fourth column, and the program in the last: `netstat -tlnp`
5. Task 5: This shows the program's file: `ps | grep sync`
6. Task 6: End it by its name: `pkill -f old-sync`
7. Task 6: Then delete it, on that machine: `rm /opt/old-sync`

## Afterwards

The list said what people **believed**. The scan showed what is **there**. A quick scan missed it too, because it only looks at well-known ports.

**In a real job:** only scan what you may scan, with written permission. A scan of somebody else's network can be a crime, and even your own can upset old equipment. That is why scans are announced and planned.

**On the exam:** a scan **without** signing in shows what an outsider sees. A **credentialed** scan signs in, and also finds missing updates and bad settings inside. Every port that nobody needs is part of the **attack surface**.

## Ways

### Scan from outside

When you don't manage the machines, or don't trust what they say about themselves.

- On **scanner**, look at every port: `nmap -p- shop files till`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program: `pkill -f old-sync`
- Delete its file: `rm /opt/old-sync`

### Ask the machines themselves

The fastest one, when you manage them. It takes a second, and also shows what a firewall hides.

- On **scanner**, see what listens on each machine. It hides addresses that start with `127.`, because only the machine itself can reach those: `for name in shop files till; do echo "$name:"; ssh $name netstat -tlnp | grep -v ' 127'; done`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program, and delete its file: `pkill -f old-sync; rm /opt/old-sync`

### Leave out what may be there

When you scan every week. What remains is new.

- On **scanner**, hide the ports that are on the list: `nmap -p- --open shop files till | grep -vE ' (ssh|http|https)$'`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program, and delete its file: `pkill -f old-sync; rm /opt/old-sync`
