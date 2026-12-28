# A password for everyone

sections: 8.2
objectives: 2.5 Access control list (ACL); 2.5 Permissions; 2.5 Least privilege
new exam: 2.4, 3.2

## Complaint

"The website couldn't read its settings, so I allowed it. Now it works. The file has the database password in it, but you have to sign in to the server to see it, and only a few people can."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. The account `trainee` can do almost nothing. Look through its eyes: `su trainee -c 'cat /etc/shop.conf'`
3. See the rights of the file, and whose it is: `ls -l /etc/shop.conf`
4. The website runs as the account `shop`. Change the owner with `chown` and the rights with `chmod`, so that `shop` can read the file and `trainee` can't. The website must keep working.
5. Is that the only copy of the password? Look for others with `find`, and deal with them.
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. In `ls -l`, the letters come in threes: the owner, the group, everybody else. `rw-` means read and write.
2. The last three letters let everybody read it. The first name after the letters is the owner. That is `root`, but the website is `shop`. So it was opened for all, because it wasn't open for the right one.
3. Give the file to `shop`: `chown shop /etc/shop.conf`
4. Then take the rights from everyone else: `chmod 600 /etc/shop.conf`
5. People often make a copy before they change something. Look for files with a similar name: `find / -name '*shop.conf*' 2>/dev/null`
6. The copy has the same password. Nobody needs it, so delete it, with its full name in place of FILE: `rm FILE`

## Afterwards

"Everybody may read it" was the quick way to make an error go away. The right question was: **which account** needs it?

The forgotten copy is what attackers look for first. Names like `.bak`, `.old` and `copy` are on every attacker's list.

Think one step further: other people could read this password for a while. So in real life you would also **change** it.

**In a real job:** search for passwords in files on purpose, before somebody else does. Bigger companies keep them in a safe for programs, a secrets manager.

**On the exam:** `600` means that the owner reads and writes, and nobody else does anything. `644` lets everybody read. Read is 4, write is 2, and run is 1. Add them up for each group of three.
