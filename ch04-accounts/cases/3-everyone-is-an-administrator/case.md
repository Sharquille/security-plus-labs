# Everyone is an administrator

sections: 4.1, 4.6
objectives: 4.6 Least privilege; 2.5 Least privilege
new exam: 3.2, 4.5

## Complaint

"Support has to restart the website now and then. That needs an administrator, so last year I gave the support team all rights. It was the only way. Now the auditor is unhappy, but support really needs that restart."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See what Ben, from support, may do now. `sudo` lets a person run a command as administrator. `-l` lists what is allowed, and `-U` says for whom: `sudo -l -U ben`
3. The rule of the support team is in a file of its own, `/etc/sudoers.d/support`. `ALL` at the end means every command. Open it with `nano`: `nano /etc/sudoers.d/support`
4. Put a better rule in its place, that allows only one program, `/usr/local/bin/restart-shop`, as administrator and without a password. It has the same form as the old one, but ends with the program in place of `ALL`. The editor warns that the file is read-only, but as administrator you can save it. Ctrl+O and Enter saves, and Ctrl+X leaves: `%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop`
5. A mistake in that file stops `sudo` for everybody. `visudo` looks for mistakes, and with `-c` it changes nothing: `visudo -c`
6. Support can now start that one program as administrator. So nobody in support may change what it does. See who may write to it, with `ls -l`: `ls -l /usr/local/bin/restart-shop`
7. Who can write to it, can put anything in it and run that as administrator. So take that right away from the support team with `chmod`. `-w` takes writing away. In front of it, type who loses it, in place of WHO: `u` for the owner, `g` for the group, or `o` for everybody else: `chmod WHO-w /usr/local/bin/restart-shop`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 6: The letters come in threes: the owner, the group, everybody else. A `w` in the second three means that the whole group may write.
2. Task 7: The team is a group, so it is `g`. The `-` takes away, and `w` is the right to write.

## Afterwards

"All rights" and "no restart" were never the only two choices.

The second step is the one that people miss. A rule for one command is worth nothing if the same people can rewrite that command. An attacker with one support password would do exactly that. It is **privilege escalation**.

**In a real job:** auditors ask for the list of everyone with administrator rights, and the reason for each. Short lists with one command are easy to defend.

**On the exam:** giving only the rights that the task needs is **least privilege**. An everyday account that becomes an administrator is privilege escalation.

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
