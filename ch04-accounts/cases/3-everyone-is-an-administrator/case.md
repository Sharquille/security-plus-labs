# Everyone is an administrator

sections: 4.1, 4.6
objectives: 4.6 Least privilege; 2.5 Least privilege
new exam: 3.2, 4.5

## Complaint

"Support has to restart the website now and then. That needs an administrator, so last year I gave the support team all rights. It was the only way. Now the auditor is unhappy, but support really needs that restart."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See what Ben, from support, may do now. `sudo` lets a person run a command as administrator: `sudo -l -U ben`
3. Change it: the support team may run `/usr/local/bin/restart-shop` as administrator, without a password, and nothing else.
4. Make sure that nobody in support can change what that command does.
5. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. The rule is in a small file of its own: `cat /etc/sudoers.d/support`
2. Its last word is the list of allowed commands. `ALL` means everything. Put the one command there instead. The editor warns that the file is read-only, but as administrator you can save it. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/sudoers.d/support`
3. The line becomes: `%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop`
4. Check it for mistakes, because a broken file stops `sudo` for everybody: `visudo -c`
5. Now the command itself. Who may write to it? `ls -l /usr/local/bin/restart-shop`
6. The group `support` may, so they could put anything in it and run that as administrator. Take that right away: `chmod g-w /usr/local/bin/restart-shop`

## Afterwards

"All rights" and "no restart" were never the only two choices.

The second step is the one that people miss. A rule for one command is worth nothing if the same people can rewrite that command. An attacker with one support password would do exactly that. It is **privilege escalation**.

**In a real job:** auditors ask for the list of everyone with administrator rights, and the reason for each. Short lists with one command are easy to defend.

**On the exam:** giving only the rights that the task needs is **least privilege**. An everyday account that becomes an administrator is privilege escalation.
