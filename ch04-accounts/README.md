# Chapter 4: accounts and access

After this lab you can close the account of somebody who left, give people only the rights they need, limit what an administrator command allows, replace passwords with keys, and ask for two different proofs.

## Start

```bash
~/development/security-plus-labs/ch04-accounts/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. The leaver | Ending an account, and every way into it | 4.3, 4.6 |
| 2. Too many rights | Groups and file rights | 4.1, 4.7 |
| 3. Everyone is an administrator | Allowing one command instead of all | 4.1, 4.6 |
| 4. Ten thousand guesses | Signing in with a key instead of a password | 4.2, 4.5, 4.8 |
| 5. The laptop on the bus | Asking for two different proofs | 4.2 |

Active Directory and Group Policy (4.4) are in [this chapter's lab on Windows](../ch04-windows/README.md). Network authentication (4.9) has no case, because it needs more machines.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 40 MB of disk, and never more than 128 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
