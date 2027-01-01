# Everyone is an administrator

sections: 4.1, 4.6, 5.7
objectives: 4.6 Least privilege; 2.5 Least privilege; 2.4 Privilege escalation
new exam: 3.2, 4.5

## Complaint

"Support has to restart the website now and then. That needs an administrator, so last year I gave the support team all rights. It was the only way. Now the auditor is unhappy, but support really needs that restart."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See what Ben, from support, may do now. `sudo` lets a person run a command as administrator. `-l` lists what is allowed, and `-U` says for whom: `sudo -l -U ben`
3. Open the rule of the support team, `/etc/sudoers.d/support`, with `nano`. It has a file of its own. `ALL` at the end means every command: `nano /etc/sudoers.d/support`
4. Put a better rule in its place, for only one program. Support may start `/usr/local/bin/restart-shop` as administrator, and without a password. The rule has the same form as the old one, but ends with the program in place of `ALL`. The editor warns that the file is read-only, but as administrator you can save it. Ctrl+O and Enter saves, and Ctrl+X leaves: `%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop`
5. Check the rule for mistakes with `visudo`. A mistake in that file stops `sudo` for everybody. With `-c`, it only looks, and changes nothing: `visudo -c`
6. See who may change the program that support can now start, `/usr/local/bin/restart-shop`. It runs as administrator, so nobody in support may change what it does. `ls -l` shows who may write to it: `ls -l /usr/local/bin/restart-shop`
7. Take the right to change it away from the support team, with `chmod`. Who can write to that program, can put anything in it and run that as administrator. `-w` takes writing away. In front of it, type who loses it, in place of WHO: `u` for the owner, `g` for the group, or `o` for everybody else: `chmod WHO-w /usr/local/bin/restart-shop`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 6: The letters come in threes: the owner, the group, everybody else. A `w` in the second three means that the whole group may write.
2. Task 7: The team is a group, so it is `g`. The `-` takes away, and `w` is the right to write.

## Afterwards

"All rights" and "no restart" were never the only two choices.

The second step is the one that people miss. A rule for one command is worth nothing if the same people can rewrite that command. An attacker with one support password would do exactly that. It is **privilege escalation**.

**In a real job:** auditors ask for the list of everyone with administrator rights, and the reason for each. Short lists with one command are easy to defend.

**On the exam:** giving only the rights that the task needs is **least privilege**. An account that gets administrator rights it was never meant to have is privilege escalation.

## Ways

### Change the file, then check it

On your own computer or in a lab. For a moment, a mistake would already count.

- On **server**, open the rule: `nano /etc/sudoers.d/support`
- The new line: `%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop`
- Check it: `visudo -c`
- Nobody in support may change the program: `chmod g-w /usr/local/bin/restart-shop`

### Let `visudo` guard the file

The usual way in a real job. It checks the file when you leave the editor, so a mistake never counts.

- On **server**, open the rule in nano, with that check: `EDITOR=nano visudo -f /etc/sudoers.d/support`
- The new line: `%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop`
- Nobody in support may change the program: `chmod g-w /usr/local/bin/restart-shop`

### Without an editor

For several servers, or in a script. The new rule is checked first, and only then put in its place.

- On **server**, write it somewhere else: `echo '%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop' > /tmp/support`
- Check it, and put it in its place: `visudo -cf /tmp/support && install -m 440 /tmp/support /etc/sudoers.d/support`
- Nobody in support may change the program: `chmod g-w /usr/local/bin/restart-shop`
