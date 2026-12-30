# A password for everyone

sections: 8.2
objectives: 2.5 Access control list (ACL); 2.5 Permissions; 2.5 Least privilege
new exam: 2.4, 3.2

## Complaint

"The website couldn't read its settings, so I allowed it. Now it works. The file has the database password in it, but you have to sign in to the server to see it, and only a few people can."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See if the account `trainee` can read the shop's settings, `/etc/shop.conf`. This account can do almost nothing. Look through its eyes: `su trainee -c` runs a command as that account. Put that command between quotation marks: here it is `cat`, with the file: `su trainee -c 'cat /etc/shop.conf'`
3. See the rights of that file, and whose it is, with `ls -l`: `ls -l /etc/shop.conf`
4. Make the account `shop` the owner of that file, with `chown`. The website runs as this account, so it keeps working. First comes the new owner, then the file: `chown shop /etc/shop.conf`
5. Take the rights away from everybody else with `chmod`. It wants one digit each for the owner, the group and everybody else. 6 means read and write, and 0 means nothing: `chmod 600 /etc/shop.conf`
6. Look for other copies of the password. People often make a copy of a file before they change something. Search the whole computer, that is `/`, for files with a similar name. `find` does it with `-name`, and a `*` in the name stands for anything. Put the name between quotation marks. `2>/dev/null` hides its error messages: `find / -name '*shop.conf*' 2>/dev/null`
7. Delete the copy that you found, with `rm`. Nobody needs it. Use its full name, with the folder, in place of FILE: `rm FILE`
8. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: The letters come in threes: the owner, the group, everybody else. `rw-` means read and write. The first name after them is the owner.
2. Task 4: The file belongs to `root`, but the website is `shop`. So somebody opened it for all, because it wasn't open for the right one.
3. Task 7: Leave `/etc/shop.conf` itself. The website needs that one.

## Afterwards

"Everybody may read it" was the quick way to make an error go away. The right question was: **which account** needs it?

The forgotten copy is what attackers look for first. Names like `.bak`, `.old` and `copy` are on every attacker's list.

Think one step further: other people could read this password for a while. So in real life you would also **change** it.

**In a real job:** search for passwords in files on purpose, before somebody else does. Bigger companies keep them in a safe for programs, a secrets manager.

**On the exam:** `600` means that the owner reads and writes, and nobody else does anything. `644` lets everybody read. Read is 4, write is 2, and run is 1. Add them up for each group of three.

## Ways

### The website owns its file

The simplest repair.

- On **server**, give the file to the website: `chown shop /etc/shop.conf`
- Nobody else may read it: `chmod 600 /etc/shop.conf`
- Look for copies: `find / -name '*shop.conf*' 2>/dev/null`
- Delete the copy, with its full name in place of FILE: `rm FILE`

### The website may only read it

Better in a real job. A website that is hacked can't change its own settings, because the file stays with `root`.

- On **server**, let the group `shop` read it, and nobody else: `chown root:shop /etc/shop.conf && chmod 640 /etc/shop.conf`
- Look for copies: `find / -name '*shop.conf*' 2>/dev/null`
- Delete the copy, with its full name in place of FILE: `rm FILE`

### Search for the password itself

When a copy may have a very different name. This looks inside the files.

- On **server**, list every file that has this password: `grep -rlF "$(grep '^password' /etc/shop.conf)" /etc /home /opt /srv /tmp /var 2>/dev/null`
- Delete the copy, with its full name in place of FILE: `rm FILE`
- Protect the real one: `chown shop /etc/shop.conf && chmod 600 /etc/shop.conf`
