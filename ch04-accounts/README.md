# Chapter 4: accounts and access

After this lab you can close the account of somebody who left, give people only the rights they need, limit what an administrator command allows, replace passwords with keys, and ask for two different proofs.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch04-accounts`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The leaver | Ending an account, and every way into it | 4.3, 4.6 |
| 2. Too many rights | Groups and file rights | 4.1, 4.7 |
| 3. Everyone is an administrator | Allowing one command instead of all | 4.1, 4.6 |
| 4. Ten thousand guesses | Signing in with a key instead of a password | 4.2, 4.5, 4.8 |
| 5. The laptop on the bus | Asking for two different proofs | 4.2 |

Active Directory and Group Policy (4.4) are in [this chapter's lab on Windows](../ch04-windows/README.md). Network authentication (4.9) has no case, because it needs more machines.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 40 MB of disk, and never more than 128 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
