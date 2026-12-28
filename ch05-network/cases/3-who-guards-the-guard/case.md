# Who guards the guard?

sections: 5.7, 5.10, 5.9
objectives: 4.1 Hardening targets; 2.5 Hardening techniques; 4.5 Firewall
new exam: 3.2, 4.1

## Complaint

"The firewall protects everything behind it. An auditor asked who can sign in to the firewall itself. I said: only we can, because only we know the password."

## Your job

1. Go to a visitor's machine on the internet, in this window. The line will then start with `visitor:~#`: `./lab.sh shell visitor`
2. See which doors of the firewall answer you. 22 is SSH, 23 is Telnet: `for port in 22 23; do nc -z -w 2 fw $port && echo "$port is open"; done`
3. Go to the firewall. Type `exit`, and then: `./lab.sh shell fw`
4. End Telnet completely, because it sends passwords without encryption. The program is called `telnetd`.
5. Read the rules for traffic **to the firewall itself**. They are in another list than the traffic that passes through.
6. Change them: only the office (10.5.3.0/24) may sign in with SSH, and everything else is refused. The website must keep working.
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: End it by its name. In a real firewall you would also switch it off in the settings: `pkill telnetd`
2. Task 5: That list is called `INPUT`: `iptables -L INPUT -n --line-numbers`
3. Task 6: The rule for the office is already there. But at the top is one that lets everybody in, on every port. Keep the rule with `ESTABLISHED`, which only lets answers through.
4. Task 6: Delete the one at the top, with its number in place of NUMBER: `iptables -D INPUT NUMBER`
5. Task 6: Is everything else refused? The first line must say `policy DROP`. If it says ACCEPT: `iptables -P INPUT DROP`

## Afterwards

Whoever controls the firewall controls the network. So its own door needs more care than any other, and a password alone isn't enough care.

Now the internet can't even try a password. That beats a good password.

**In a real job:** companies manage such machines through a separate network, or through one well-guarded computer, the **jump server**. They also change the maker's password on the first day, and install updates before anything else.

**On the exam:** Telnet (23) becomes SSH (22), and HTTP becomes HTTPS. A new router: change the default password, update it, and switch off what you don't use. That is **hardening**.
