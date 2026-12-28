# The leaver

sections: 4.3, 4.6
objectives: 4.6 Provisioning/de-provisioning user accounts
new exam: 4.5

## Complaint

"Mia's last day was Friday. We changed her password that evening, so she can't get in any more. But the list of visitors says that she signed in on Sunday. That must be a mistake. Oh, and keep her files: we need her orders for January."

## Your job

1. Mia's own laptop is still here. Go to it, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Try what Mia would do, without any password. `exit` brings you back to the laptop: `ssh -i keys/mia mia@server`
3. Now go to the server as its administrator. The line will then start with `server:~#`: `ssh server`
4. Find out what still lets her in. It isn't her password. Look in the folder `/home/mia/.ssh`.
5. End Mia's account with `usermod`, so that neither a password nor a key works. Don't delete her files.
6. Type `exit` once, so you are back on the laptop, and try Mia's key again. Now the server must refuse her. Ctrl+C stops its question for a password.
7. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Every line in this file is a key that opens her account: `cat /home/mia/.ssh/authorized_keys`
2. Task 4: Mia has the other half of that key on her laptop. So a new password changes nothing.
3. Task 5: `userdel -r` would delete her files too, so that isn't the one. An account can also have an end date. See Mia's: `chage -l mia`
4. Task 5: An end date in the past closes the account for everything. Day 1 is 2 January 1970. Do that, and lock the password in the same command: `usermod --lock --expiredate 1 mia`
5. Task 6: It is the command from task 2. The server now asks for a password, and refuses every one.

## Afterwards

There were two ways in, and only one was closed. A new password does nothing to a key, and nothing to a sign-in that is still open. On many Linux systems even a locked password lets the key through. The end date stops both.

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
