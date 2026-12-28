# Blocked, but still here

sections: 5.4
objectives: 4.5 Rules; 4.5 Access lists; 4.5 Firewall
new exam: 4.1

## Complaint

"Somebody at 10.5.1.66 attacks our website. I blocked that address in the firewall yesterday. The rule is there, I can see it. But they are still in the website's log. Is the firewall broken?"

## Your job

1. Go to the attacker's machine, in this window. The line will then start with `attacker:~#`: `./lab.sh shell attacker`
2. See that the website still answers them, then type `exit`: `curl -m 3 http://web`
3. Go to the firewall. The line will then start with `fw:~#`: `./lab.sh shell fw`
4. Read the rules for traffic that passes through, with their numbers: `iptables -L FORWARD -n --line-numbers`
5. Follow the attacker through the rules, and find out why the block does nothing. Then change the rules with `iptables`, so that it works. Other visitors must still reach the website.
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 5: A firewall reads its rules from top to bottom, and **stops at the first one that fits**. Which rule does the attacker meet first?
2. Task 5: Rule 2 lets everybody reach the website on port 80. The block comes after it, so it is never reached.
3. Task 5: Put the block on top. `-I` means insert, and `1` is the place: `iptables -I FORWARD 1 -s 10.5.1.66 -j DROP`
4. Task 5: Look again at the numbers. The old rule at the bottom does nothing, so delete it, with its number in place of NUMBER: `iptables -D FORWARD NUMBER`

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
