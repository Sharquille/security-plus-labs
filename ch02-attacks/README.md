# Chapter 2: attacks, tricks and malware

After this lab you can see where a mail really came from, find a hidden program that keeps starting itself, and find a bad file by its fingerprint and lock it away.

## Start

```bash
~/development/security-plus-labs/ch02-attacks/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. The new bank account | Reading the hidden lines of a mail | 2.2 |
| 2. The slow computer | Finding a hidden program and what starts it | 2.3 |
| 3. The wanted list | Comparing fingerprints, and quarantine | 2.3 |

Section 2.1 (who attacks, and why) has no case, because there is nothing in it to do on a machine. The notes' own questions cover it.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 30 MB of disk, and never more than 64 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
