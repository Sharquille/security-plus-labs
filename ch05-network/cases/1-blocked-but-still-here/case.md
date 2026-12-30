# Blocked, but still here

sections: 5.4
objectives: 4.5 Rules; 4.5 Access lists; 4.5 Firewall
new exam: 4.1

## Complaint

"Somebody at 10.5.1.66 attacks our website. I blocked that address in the firewall yesterday. The rule is there, I can see it. But they are still in the website's log. Is the firewall broken?"

## Your job

1. Go to the attacker's machine, in this window. The line will then start with `attacker:~#`: `./lab.sh shell attacker`
2. See that the website, `http://web`, still answers them. `curl` gets a page, and `-m 3` gives up after three seconds: `curl -m 3 http://web`
3. Type `exit`, and go to the firewall. The line will then start with `fw:~#`: `./lab.sh shell fw`
4. Read the rules for traffic that passes through, the list `FORWARD`. `iptables` shows it with `-L`. Add `-n` for plain numbers, and `--line-numbers` for a number in front of each rule. A firewall reads them from top to bottom, and **stops at the first one that fits**. Find the one that the attacker meets first: `iptables -L FORWARD -n --line-numbers`
5. Put the block on top, so it comes first. `iptables -I` means insert. Then come the list, `FORWARD`, and the place, 1. `-s` is where the traffic comes from, with the attacker's address in place of ADDRESS, and `-j DROP` throws it away: `iptables -I FORWARD 1 -s ADDRESS -j DROP`
6. Look again at the rules with their numbers, as in task 4. The old block is still at the bottom, and does nothing: `iptables -L FORWARD -n --line-numbers`
7. Delete the old block at the bottom. `iptables -D` wants the list, `FORWARD`, and the rule's number, in place of NUMBER: `iptables -D FORWARD NUMBER`
8. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Rule 2 lets everybody reach the website on port 80. The block comes after it, so it is never reached.
2. Task 5: The old block has the address: it is the line with `DROP`. Other visitors still reach the website, because the new one is only for that address.
3. Task 7: 10.5.1.66 is in the list twice now. Rule 1 is the new one, so keep that.

## Afterwards

The rule was right, and in the wrong place. The firewall did exactly what the list said.

So the order is: narrow rules first, wide rules below them, and at the bottom "everything else is refused". That last one is the **implicit deny**. Here it is the word `DROP` in the line `Chain FORWARD (policy DROP)`.

**In a real job:** test a block from the blocked side, as you did with `curl`. And know that an attacker can change address in a minute, so a block wins time, no more.

**On the exam:** "a rule was added but has no effect" is nearly always about **order**. The list itself is an access control list (ACL). Each line is one entry.

## Ways

### By number

When you look at the rules first, and change them by hand.

- On **fw**, see the order: `iptables -L FORWARD -n --line-numbers`
- Put the block on top: `iptables -I FORWARD 1 -s 10.5.1.66 -j DROP`
- Delete the old one, with its number in place of NUMBER: `iptables -D FORWARD NUMBER`

### By the rule itself

In a script. A number changes when somebody adds a rule, but the rule stays the same.

- On **fw**, take the old one away, and put it on top: `iptables -D FORWARD -s 10.5.1.66 -j DROP; iptables -I FORWARD 1 -s 10.5.1.66 -j DROP`

### Before all other work

During a flood of traffic. The table `raw` comes first, so the firewall spends almost no time on these packets. It also protects the firewall itself.

- On **fw**, throw them away as they come in: `iptables -t raw -I PREROUTING -s 10.5.1.66 -j DROP`
- See how many were stopped, in the column `pkts`: `iptables -t raw -L PREROUTING -n -v`
