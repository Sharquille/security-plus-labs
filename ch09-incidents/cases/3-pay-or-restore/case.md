# Pay, or restore?

sections: 9.5, 9.1, 2.3
objectives: 3.4 Backups; 3.4 Recovery; 4.8 Eradication; 4.8 Recovery; 2.4 Ransomware
new exam: 3.4, 4.7

## Complaint

"All our files are locked, and there's a note that asks for money! But we have a backup every night. I'll put last night's back, and we're open again in five minutes."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. Look at the damage, and at the backups: `ls -l /srv/shop /backup`
3. See who can sign in as administrator. The attacker left a key behind. Find it in the list of trusted keys, and remove only that one: `cat /root/.ssh/authorized_keys`
4. Find the **newest backup that is still good**.
5. Remove the locked files and the note from `/srv/shop`, and put the good files back.
6. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Do this on the server, never on your own computer. The name at the end of each key says whose it is. `ch09-incidents` belongs to the lab. Delete the other line. Ctrl+K deletes it, Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /root/.ssh/authorized_keys`
2. Look into a backup without unpacking it. Do this for each one, starting with the newest: `tar -tzf /backup/2026-12-26.tar.gz`
3. A backup with `.locked` files was made **after** the attack. You need the newest one without them.
4. On the server, clear the folder: `rm /srv/shop/*`
5. Unpack the good one, with its date in place of DATE: `tar -xzf /backup/DATE.tar.gz -C /srv/shop`
6. See if the orders can be read: `tail /srv/shop/orders.csv`

## Afterwards

Last night's backup was worthless: the files were already locked when it was made. With only one backup, you would have had to choose between paying and losing everything.

You also closed the door **before** you put the files back. In the other order, they could be locked again within the hour.

The orders of the last days are gone. How many days you can afford to lose is the **recovery point objective** (RPO). How long you can be closed is the recovery time objective (RTO). Nobody can decide that during an attack.

**In a real job:** try a restore a few times a year. A backup that nobody ever restored is only a hope. Keep one copy that the network can't reach or change.

**On the exam:** containment, then eradication, then recovery. Backups are a corrective control. Paying gives no guarantee, and may even be against the law.
