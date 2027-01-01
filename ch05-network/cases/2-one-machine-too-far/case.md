# One machine too far

sections: 5.3, 5.1, 5.4
objectives: 3.2 Security zones; 4.5 Screened subnets; 2.5 Segmentation
new exam: 3.2, 4.1

## Complaint

"The web designer couldn't work, so I opened the firewall a bit more. Now everything works! The website is in its own network, away from the office, so we're still safe. Right?"

## Your job

The website only needs two things: visitors reach it on port 80, and it reaches the database on the machine `office`, on port 5432.

1. Go to the website's machine, in this window. The line will then start with `web:~#`: `./lab.sh shell web`
2. See how far an attacker would get from this machine. Try to sign in to the machine `office` with `ssh`, and run `hostname` there, which says on which machine you are: `ssh office hostname`
3. Type `exit`, and go to the firewall. The line will then start with `fw:~#`: `./lab.sh shell fw`
4. Read the firewall's rules for traffic that passes through, the list `FORWARD`. `iptables` shows it with `-L`. Add `-n` for plain numbers, and `--line-numbers`. Read each rule as a sentence: from where, to where, on which port. 10.5.1 is the internet, 10.5.2 is the website's network, and 10.5.3 is the office: `iptables -L FORWARD -n --line-numbers`
5. Delete the two rules that allow more than those two things. Start with the lowest one, because the numbers move up after each one. `iptables -D` wants the list, `FORWARD`, and the rule's number, in place of NUMBER: `iptables -D FORWARD NUMBER`
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: The answer is the name of the machine in the office. So the website's machine can sign in there.
2. Task 4: `0.0.0.0/0` means anywhere. A rule without a port at the end is for every port.
3. Task 5: The rules that you need are already there: port 80 to the website, and port 5432 from the website to the office. Leave rule 1 alone too. It only lets **answers** through, which is what `ESTABLISHED` means.
4. Task 5: Two other rules have no port at the end, so they allow every port: one to the website, and one from the website to the office.

## Afterwards

The website sits in a **screened subnet**: a network of its own, between the internet and the office. It gets attacked first, because everyone can reach it. The firewall behind it must then hold.

A wall with an open door isn't a wall. With the wide rule, a hacked website was a hacked office.

**In a real job:** ask "what does it need?", not "what makes the error go away?" Write the reason next to each rule. Wide rules that were made in a hurry are the ones that nobody dares to delete later.

**On the exam:** public servers belong in the screened subnet, and databases belong inside. If the website needs one, allow only that one port to that one machine. An attacker who hops from one machine to the next uses **lateral movement**. Segmentation is what stops it.

## Ways

### By number

When you look at the rules first, and change them by hand.

- On **fw**, see the rules: `iptables -L FORWARD -n --line-numbers`
- Delete the two wide ones, from the bottom up, with the number in place of NUMBER: `iptables -D FORWARD NUMBER`

### By the rule itself

When you can't make a mistake with a number.

- On **fw**, see the rules in the form in which you type them: `iptables -S FORWARD`
- Type the wide ones again, with `-D` in place of `-A`. The first: `iptables -D FORWARD -d 10.5.2.20/32 -j ACCEPT`
- The second: `iptables -D FORWARD -s 10.5.2.0/24 -d 10.5.3.0/24 -j ACCEPT`

### All rules at once

When many rules change. The new list replaces the old one in one moment, so there is never half a list.

- On **fw**, keep a copy, for if it goes wrong: `iptables-save -t filter > before.txt`
- Load the list again, without the two wide rules: `grep -vE -- '-A FORWARD (-d 10.5.2.20/32|-s 10.5.2.0/24 -d 10.5.3.0/24) -j ACCEPT' before.txt | iptables-restore`
