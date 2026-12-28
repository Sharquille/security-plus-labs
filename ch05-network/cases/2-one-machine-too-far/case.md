# One machine too far

sections: 5.3, 5.1, 5.4
objectives: 3.2 Security zones; 4.5 Screened subnets; 2.5 Segmentation
new exam: 3.2, 4.1

## Complaint

"The web designer couldn't work, so I opened the firewall a bit more. Now everything works! The website is in its own network, away from the office, so we're still safe. Right?"

## Your job

The website only needs two things: visitors reach it on port 80, and it reaches the database on the machine `office`, on port 5432.

1. Go to the website's machine, in this window. The line will then start with `web:~#`: `./lab.sh shell web`
2. Imagine that an attacker took over this machine. See how far they get, and type `exit` afterwards: `ssh office hostname`
3. Go to the firewall. The line will then start with `fw:~#`: `./lab.sh shell fw`
4. Read the rules, with their numbers: `iptables -L FORWARD -n --line-numbers`
5. Which rules allow more than those two things? Delete them, with `iptables -D`.
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. 10.5.1 is the internet, 10.5.2 is the website's network, and 10.5.3 is the office. Read each rule as a sentence: from where, to where, on which port. `0.0.0.0/0` means anywhere.
2. Leave rule 1 alone. It only lets **answers** through, which is what `ESTABLISHED` means. Two other rules have no port at the end, so they allow every port: one to the website, and one from the website to the office.
3. The rules that you need are already there: port 80 to the website, and port 5432 from the website to the office. So you only have to delete.
4. Delete from the bottom up, because the numbers move up after each one. Use the number in place of NUMBER: `iptables -D FORWARD NUMBER`

## Afterwards

The website sits in a **screened subnet**: a network of its own, between the internet and the office. It gets attacked first, because everyone can reach it. The firewall behind it must then hold.

A wall with an open door isn't a wall. With the wide rule, a hacked website was a hacked office.

**In a real job:** ask "what does it need?", not "what makes the error go away?" Write the reason next to each rule. Wide rules that were made in a hurry are the ones that nobody dares to delete later.

**On the exam:** public servers belong in the screened subnet, and databases belong inside. An attacker who hops from one machine to the next uses **lateral movement**. Segmentation is what stops it.
