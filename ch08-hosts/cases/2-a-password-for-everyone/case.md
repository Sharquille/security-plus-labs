# A password for everyone

sections: 8.2
objectives: 2.5 Access control list (ACL); 2.5 Permissions; 2.5 Least privilege
new exam: 2.4, 3.2

## Complaint

"The website couldn't read its settings, so I allowed it. Now it works. The file has the database password in it, but you have to sign in to the server to see it, and only a few people can."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. The account `trainee` can do almost nothing. Look through its eyes: `su trainee -c 'cat /etc/shop.conf'`
3. See the rights of that file, and whose it is.
4. The website runs as the account `shop`. Change the owner with `chown` and the rights with `chmod`, so that `shop` can read the file and `trainee` can't. The website must keep working.
5. Is that the only copy of the password? Look for others, and deal with them. `find` searches the whole computer.
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: `ls -l` shows both: `ls -l /etc/shop.conf`
2. Task 3: The letters come in threes: the owner, the group, everybody else. `rw-` means read and write. The first name after them is the owner.
3. Task 4: The file belongs to `root`, but the website is `shop`. So somebody opened it for all, because it wasn't open for the right one.
4. Task 4: Give the file to `shop`: `chown shop /etc/shop.conf`
5. Task 4: Then take the rights from everyone else: `chmod 600 /etc/shop.conf`
6. Task 5: People often make a copy before they change something. Look for files with a similar name: `find / -name '*shop.conf*' 2>/dev/null`
7. Task 5: The copy has the same password. Nobody needs it, so delete it, with its full name in place of FILE: `rm FILE`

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
