# The leaver

sections: 4.1, 4.6
objectives: 4.6 Provisioning/de-provisioning user accounts
new exam: 4.5

## Complaint

"Mia's last day was Friday. We changed her password that evening, so she can't get in any more. But the sign-in log says that she signed in on Sunday. That must be a mistake. Oh, and keep her files: we need her orders for January."

## Your job

1. Go to Mia's own laptop, in this window. It is still here. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Try what Mia would do, without any password. `ssh` signs in with the key after `-i`, here `keys/mia`, as `mia@server`. `exit` brings you back to the laptop: `ssh -i keys/mia mia@server`
3. Now go to the machine `server` with `ssh`, as its administrator. The line will then start with `server:~#`: `ssh server`
4. See what still lets her in. Every line in her file `/home/mia/.ssh/authorized_keys` is a key that opens her account. `cat` shows it: `cat /home/mia/.ssh/authorized_keys`
5. See if Mia's account has an end date. `chage` shows it with `-l`: `chage -l mia`
6. End her account with `usermod`. `--expiredate` sets the last day. A date in the past closes the account for passwords and for keys, and day 1 is 2 January 1970. `--lock` also locks her password: `usermod --lock --expiredate 1 mia`
7. Type `exit` once to go back to the laptop, and try Mia's key again, as in task 2. Now the server asks for a password, and refuses every one. Ctrl+C stops it: `ssh -i keys/mia mia@server`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Mia has the other half of that key on her laptop. So a new password changes nothing.
2. Task 6: `userdel -r` would delete her files too, so that isn't the one.

## Afterwards

There were two ways in, and only one was closed. A new password does nothing to a key, and nothing to a sign-in that is still open. On many Linux systems even a locked password lets the key through. The end date stops new sign-ins with either one. A sign-in that is already open must be ended separately.

Her files are still there, and still belong to her account. That is the reason to **disable** an account first, and delete it later.

**In a real job:** a leaver has more than one door: keys, phone, VPN, cloud services, shared passwords. Good companies have one list for it, start it on the last day, and end open sessions too.

**On the exam:** "left the company, but keep the data" means **disable** the account. The whole process is **deprovisioning**. A contractor whose last day you already know gets an end date on the first day.

## Ways

### Look, then close

When you want to know how she still got in.

- On **server**, see which keys open her account: `cat /home/mia/.ssh/authorized_keys`
- See if the account has an end date: `chage -l mia`
- Lock the password, and end the account: `usermod --lock --expiredate 1 mia`

### Only an end date

When somebody comes back later, for example after a long leave. The password and the key stay as they are, but neither works.

- On **server**, end the account on day 1, which is 2 January 1970: `chage -E 1 mia`
- See the result: `chage -l mia`
- Later, `-1` in place of `1` opens the account again.

### Also look who is signed in now

On somebody's last day. An end date stops new sign-ins, but not one that is open already.

- On **server**, lock the password, and end the account: `usermod --lock --expiredate 1 mia`
- See if anything of hers still runs: `ps -o user,pid,args | grep '^mia'`
- If nothing appears, she isn't signed in. Otherwise, end those programs by their number, with `kill`.
