# The new access point

sections: 4.8, 8.6
objectives: 4.1 AAA/Remote Authentication Dial-In User Service (RADIUS); 3.2 EAP (Extensible Authentication Protocol); 3.2 802.1X
new exam: 4.1, 4.5

## Complaint

"Yesterday we put a new access point upstairs, because the old one broke. Since then nobody can join. We gave Ana a new password two times, and that didn't help either. Now she has her old one back."

## Your job

The lab has no radio. Its program `join` does what a laptop does, and tells you what happens. The login itself is real.

1. Go to the laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. See the problem for yourself. Ana's settings are in `ana.conf`, and `join` joins the Wi-Fi with the settings that you name. Read what it says: a wrong password sounds different: `join ana.conf`
3. Go to the **RADIUS server**, the machine `radius`, with `ssh`. It checks the accounts, so the access point passes each login on to it: `ssh radius`
4. See what the RADIUS server thought of it. It writes down everything in `/var/log/radius/radius.log`. `tail` shows the end of a file: `tail /var/log/radius/radius.log`
5. Open the list of access points that it knows, `/etc/raddb/clients.conf`, with `nano`. It only answers those: `nano /etc/raddb/clients.conf`
6. Change the address of the old access point into that of the new one. The old one is still in the list. The new address is the one that you saw in task 4, in place of ADDRESS. Ctrl+O and Enter saves, and Ctrl+X leaves: `ipaddr = ADDRESS`
7. Let the RADIUS server use the new list: `restart-radius`
8. Type `exit` once to go back to the laptop, and try again, as in task 2. It still fails: `join ana.conf`
9. Look at the RADIUS server's log again. Is it still the same message? `ssh` can run one command there, if you put it after the machine's name. With `tail -n 3` you see only the last three lines: `ssh radius tail -n 3 /var/log/radius/radius.log`
10. See which **secret** the new access point uses. It shares one with the RADIUS server, so that no stranger can play the access point. It is in `/etc/hostapd.conf` on the machine `ap`. `ssh` with `grep` shows only the lines with the word `secret`: `ssh ap grep secret /etc/hostapd.conf`
11. Go to the RADIUS server again with `ssh`: `ssh radius`
12. Open its list of access points with `nano`, as in task 5: `nano /etc/raddb/clients.conf`
13. Give the access point the secret that it really uses, in place of SECRET. Ctrl+O and Enter saves, and Ctrl+X leaves: `secret = SECRET`
14. Let the RADIUS server use it: `restart-radius`
15. Type `exit` once to go back to the laptop, and try again, as in task 2. Now Ana must get in: `join ana.conf`
16. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: "No answer" isn't the same as "refused". A wrong password gets an answer: no.
2. Task 4: Look for the words **unknown client**. The address after them is that of the machine that asked.
3. Task 6: Only the numbers after `ipaddr =` change. The curly brackets and the secret stay.
4. Task 9: The words are now `Shared secret is incorrect`. So it knows the address now, but it doesn't believe that it is really the access point.
5. Task 13: The secret is what comes after `auth_server_shared_secret=`. Type it without spaces.

## Afterwards

Ana's password was right all the time. The RADIUS server never looked at it. It didn't know the new access point's address, and after that repair, the two didn't have the same secret.

**In a real job:** read the RADIUS server's log before you give anybody a new password. If one person can't get in, look at the account. If nobody can, look at what changed. And give each access point a secret of its own: if one is stolen, the others are still safe.

**On the exam:** the access point is the **RADIUS client**, not the laptop. It sends an **Access-Request**, and gets an **Access-Accept** or an **Access-Reject**. Port **1812** is for logins, and 1813 is for accounting: who was on, and for how long. The **shared secret** is between the access point and the server. Users never see it.

## Ways

### One fault at a time

When you don't know what is wrong. Each message in the log leads to the next step.

- On **radius**, see who was refused: `tail /var/log/radius/radius.log`
- Repair the list: `nano /etc/raddb/clients.conf`
- Use it: `restart-radius`

### Compare the two sides

When somebody just replaced an access point. Address and secret are the two things that must be the same on both sides, so look at both at once.

- On **radius**, see what the list says: `grep -E 'ipaddr|secret =' /etc/raddb/clients.conf`
- See what the access point has. `hostname -i` shows its address: `ssh ap 'hostname -i; grep secret /etc/hostapd.conf'`
- Change both in one go. `sed` replaces the first piece by the second: `sed -i -e 's/ipaddr = .*/ipaddr = 10.8.30.20/' -e 's/secret = .*/secret = silver-ladder-4/' /etc/raddb/clients.conf`
- Use it: `restart-radius`
