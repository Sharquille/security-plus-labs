# Chapter 9: when it went wrong

After this lab you can build a timeline from clocks that don't agree, save evidence before it disappears, and bring back files without paying.

## Start

```bash
~/development/security-plus-labs/ch09-incidents/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. Which came first? | A timeline from several logs | 9.1, 9.2 |
| 2. The program on port 4444 | Saving evidence, and who had it | 9.1, 9.3 |
| 3. Pay, or restore? | Choosing a good backup, and closing the way in | 9.1, 9.5 |

Spare locations and spare power (9.4) have no case, because they are buildings and contracts.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 25 MB of disk, and never more than 128 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
