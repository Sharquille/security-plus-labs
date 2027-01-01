# Pay, or restore?

sections: 9.5, 9.1, 2.3
objectives: 3.4 Backups; 3.4 Recovery; 4.8 Eradication; 4.8 Recovery; 2.4 Ransomware
new exam: 3.4, 4.7

## Complaint

"All our files are locked, and there's a note that asks for money! But we have a backup every night. I'll put last night's back, and we're open again in five minutes."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. Look at the damage in `/srv/shop`, and at the backups in `/backup`, with `ls -l`: `ls -l /srv/shop /backup`
3. Remove the key that the attacker left behind to come back later. Remove only that one from the list of trusted keys, `/root/.ssh/authorized_keys`, which you open with `nano`. Ctrl+K deletes a line, Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /root/.ssh/authorized_keys`
4. Find the **newest backup that is still good**. `tar -tzf` shows what is in one without unpacking it. See each one in `/backup`, starting with the newest, `2026-12-26.tar.gz`. Then use the date of the one before, in place of DATE: `tar -tzf /backup/DATE.tar.gz`
5. Remove the locked files and the note from `/srv/shop`, on the server. `rm` does it, and `*` means everything in that folder: `rm /srv/shop/*`
6. Put the good files back, from the good backup. `tar -xzf` unpacks it, and `-C` says where: `/srv/shop`. Use the good date in place of DATE: `tar -xzf /backup/DATE.tar.gz -C /srv/shop`
7. See if the orders can be read again. `tail` shows the end of a file, here `/srv/shop/orders.csv`: `tail /srv/shop/orders.csv`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: Do this on the server, never on your own computer. The name at the end of each key says whose it is. `ch09-incidents` belongs to the lab. Delete the other line.
2. Task 4: A backup with `.locked` files was made **after** the attack. You need the newest one without them.

## Afterwards

This was **ransomware**: a program encrypts your files, and somebody asks money for the key. Last night's backup was worthless: the files were already locked when it was made. With only one backup, you would have had to choose between paying and losing everything.

You also closed the door **before** you put the files back. In the other order, they could be locked again within the hour.

The orders of the last days are gone. How many days you can afford to lose is the **recovery point objective** (RPO). How long you can be closed is the recovery time objective (RTO). Nobody can decide that during an attack.

**In a real job:** try a restore a few times a year. A backup that nobody ever restored is only a hope. Keep one copy that the network can't reach or change.

**On the exam:** containment, then eradication, then recovery. Backups are a corrective control. Paying gives no guarantee, and may even be against the law.

## Ways

### Look into each backup

When there are only a few.

- On **server**, take the attacker's key out of the list: `nano /root/.ssh/authorized_keys`
- Look into a backup, with its date in place of DATE: `tar -tzf /backup/DATE.tar.gz`
- Clear the folder: `rm /srv/shop/*`
- Unpack the newest good one: `tar -xzf /backup/DATE.tar.gz -C /srv/shop`

### Check all backups at once

When there are many. You see at a glance on which day it happened.

- On **server**, count the locked files in every backup: `for file in /backup/*; do echo "$file: $(tar -tzf $file | grep -c locked) locked"; done`
- Take the attacker's key out of the list, by its name: `sed -i '/quick-support/d' /root/.ssh/authorized_keys`
- Clear the folder: `rm /srv/shop/*`
- Unpack the newest one with 0, with its date in place of DATE: `tar -xzf /backup/DATE.tar.gz -C /srv/shop`

### Keep the locked files

In a real case. Sometimes the police find the attacker's key later, and then you can still open them.

- On **server**, take the attacker's key out of the list, but keep a copy as evidence: `cp /root/.ssh/authorized_keys /root/keys-found.txt && sed -i '/quick-support/d' /root/.ssh/authorized_keys`
- Move the locked files away: `mkdir /root/locked && mv /srv/shop/* /root/locked/`
- Find the newest backup without locked files, and unpack it: `for file in $(ls -r /backup/*); do tar -tzf $file | grep -q locked || { tar -xzf $file -C /srv/shop; echo "Used $file"; break; }; done`
