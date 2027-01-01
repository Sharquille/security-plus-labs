# The forgotten door

sections: 7.2, 5.8
objectives: 4.3 Vulnerability scan; 2.2 Open service ports
new exam: 2.4, 4.3

## Complaint

"We have three machines: `shop`, `files` and `checkout`. Our list says that `shop` has a website, and that you can manage all three over SSH. Nothing else is open. The insurance company wants proof. Can you just send them our list?"

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. Look at the most used 1,000 ports of the three machines: `shop`, `files` and `checkout`. `nmap` does that when you only give it the names: `nmap shop files checkout`
3. Find the open port that isn't on the list. A machine has 65,535 ports, and you saw only a small part. `nmap` looks at all of them with `-p-`: `nmap -p- shop files checkout`
4. Ask that port what it is. `nmap -sV` asks for the version, and `-p` says which port. Use the number and the machine that you found in place of PORT and NAME: `nmap -sV -p PORT NAME`
5. Go from the scanner to that machine, in place of NAME, with `ssh`: `ssh NAME`
6. See which program is behind that port. `netstat` shows it with `-tlnp`: `t` for TCP, `l` for listening, `n` for plain numbers, and `p` for the program. The port is in the fourth column, and the program in the last: `netstat -tlnp`
7. See which program uses `nc`, and where its file is. `nc` itself is only a helper. `ps` lists all programs. Send that to `grep`, and look for `sync`: `ps | grep sync`
8. End that program by its name, in place of PROGRAM. `pkill` does it, and `-f` looks in the whole line that `ps` showed: `pkill -f PROGRAM`
9. Delete its file with `rm`, so nobody can start it again. Use its full name, with the folder, in place of FILE: `rm FILE`
10. Type `exit` until your own computer's name is back. Then give the port, in place of PORT: `./lab.sh check PORT`

## Hints

1. Task 3: On the list are 22 (SSH) on every machine, and 80 and 443 (the website) on `shop`. What else does the scan show?
2. Task 8: The list has its file, with the folder in front. The name is what comes after the last `/`.
3. Task 9: Do this on that machine, never on your own computer. The line must start with the machine's name.

## Afterwards

The list said what people **believed**. The scan showed what is **there**. A quick scan missed it too, because it only looks at the 1,000 most used ports.

**In a real job:** only scan what you may scan, with written permission. A scan of somebody else's network can be a crime, and even your own can upset old equipment. That is why scans are announced and planned.

**On the exam:** a scan **without** signing in shows what an outsider sees. A **credentialed** scan signs in, and also finds missing updates and bad settings inside. Every port that nobody needs is part of the **attack surface**.

## Ways

### Scan from outside

When you don't manage the machines, or don't trust what they say about themselves.

- On **scanner**, look at every port: `nmap -p- shop files checkout`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program: `pkill -f old-sync`
- Delete its file: `rm /opt/old-sync`

### Ask the machines themselves

The fastest one, when you manage them. It takes a second, and also shows what a firewall hides.

- On **scanner**, see what listens on each machine. It hides addresses that start with `127.`, because only the machine itself can reach those: `for name in shop files checkout; do echo "$name:"; ssh $name netstat -tlnp | grep -v ' 127'; done`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program, and delete its file: `pkill -f old-sync; rm /opt/old-sync`

### Leave out what may be there

When you scan every week. What remains is new.

- On **scanner**, hide the ports that are on the list: `nmap -p- --open shop files checkout | grep -vE ' (ssh|http|https)$'`
- Go to the machine with one too many, with its name in place of NAME: `ssh NAME`
- End the program, and delete its file: `pkill -f old-sync; rm /opt/old-sync`
