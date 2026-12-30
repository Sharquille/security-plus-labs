# Chapter 2: attacks, tricks and malware

After this lab you can see where a mail really came from, find a hidden program that keeps starting itself, and find a bad file by its fingerprint and lock it away.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch02-attacks`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The new bank account | Reading the hidden lines of a mail | 2.2 |
| 2. The slow computer | Finding a hidden program and what starts it | 2.3 |
| 3. The wanted list | Comparing fingerprints, and quarantine | 2.3 |

Section 2.1 (who attacks, and why) has no case, because there is nothing in it to do on a machine.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 30 MB of disk, and never more than 64 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
