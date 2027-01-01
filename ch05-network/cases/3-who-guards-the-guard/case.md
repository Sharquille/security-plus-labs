# Who guards the guard?

sections: 5.7, 5.10, 5.9
objectives: 4.1 Hardening targets; 2.5 Hardening techniques; 2.5 Disabling ports/protocols; 4.5 Firewall
new exam: 3.2, 4.1

## Complaint

"The firewall protects everything behind it. An auditor asked who can sign in to the firewall itself. I said: only we can, because only we know the password."

## Your job

1. Go to a visitor's machine on the internet, in this window. The line will then start with `visitor:~#`: `./lab.sh shell visitor`
2. See which ports of the firewall are open to you. The firewall is the machine `fw`. Port 22 is SSH, and 23 is Telnet. `nc -z` only tries if a port answers: it wants the machine and the port, and `-w 2` waits two seconds at most. It says nothing by itself, so put `&& echo open` after it: that shows `open` only if somebody answered. Try both ports, one after the other. A `for` can also try both in one go: `for port in 22 23; do nc -z -w 2 fw $port && echo "$port is open"; done`
3. Type `exit`, and go to the firewall. The line will then start with `fw:~#`: `./lab.sh shell fw`
4. End Telnet completely. It sends passwords without encryption. `pkill` ends a program by its name, here `telnetd`: `pkill telnetd`
5. Read the rules for traffic **to the firewall itself**. They are in another list, called `INPUT`. `iptables` shows it with `-L`. Add `-n` for plain numbers, and `--line-numbers`: `iptables -L INPUT -n --line-numbers`
6. Delete the rule at the top, which lets everybody in, on every port. Only the office (10.5.3.0/24) may sign in with SSH, and the rule for that is already there. `iptables -D` wants the list, `INPUT`, and the rule's number, in place of NUMBER: `iptables -D INPUT NUMBER`
7. Refuse everything that no rule allows. That is the list's policy: `iptables -P` sets it, for `INPUT`, to `DROP`. The website keeps working, because its traffic only passes through: `iptables -P INPUT DROP`
8. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: In a real firewall you would also switch it off in the settings, so it doesn't come back.
2. Task 6: Keep the rule with `ESTABLISHED`, which only lets answers through.
3. Task 7: Look at the list again, as in task 5. The first line must now say `policy DROP`.

## Afterwards

Whoever controls the firewall controls the network. So signing in to it needs more care than anything else, and a password alone isn't enough care.

Now the internet can't even try a password. That beats a good password.

**In a real job:** companies manage such machines through a separate network, or through one well-guarded computer, the **jump server**. They also change the default password on the first day, and install updates before anything else.

**On the exam:** Telnet (23) becomes SSH (22), and HTTP becomes HTTPS. A new router: change the default password, update it, and switch off what you don't use. That is **hardening**.

## Ways

### By number

When you look at the rules first, and change them by hand.

- On **fw**, end Telnet: `pkill telnetd`
- See the rules for the firewall itself: `iptables -L INPUT -n --line-numbers`
- Delete the one that lets everybody in, with its number in place of NUMBER: `iptables -D INPUT NUMBER`
- Refuse what no rule allows: `iptables -P INPUT DROP`

### Start from what listens

When you take over a firewall that you don't know. It shows every open port, also one that a scan from outside doesn't find.

- On **fw**, see which programs listen for connections. What starts with `127.` is only for the firewall itself: `netstat -tlnp`
- End the one that shouldn't be there: `pkill telnetd`
- See the rules in the form in which you type them: `iptables -S INPUT`
- Refuse everything first, and then delete the wide rule. So there is no moment without a rule: `iptables -P INPUT DROP && iptables -D INPUT -p tcp -j ACCEPT`
