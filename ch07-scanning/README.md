# Chapter 7: finding and repairing weaknesses

After this lab you can find a program that nobody knew about, choose which of forty findings to repair tonight, and prove that a repair worked.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch07-scanning`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The forgotten door | Scanning machines, and comparing with the list | 7.2 |
| 2. Forty findings, one evening | Deciding what comes first | 7.1 |
| 3. Repair, then scan again | Repairing, and checking the repair | 7.1, 7.2 |

Alerts (7.3) are in chapter 6's lab, case 4. Penetration tests (7.4) have no case, because most of the work is agreeing what is allowed.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 60 MB of disk, and never more than 320 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
