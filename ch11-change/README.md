# Chapter 11: changing things safely

After this lab you can undo one bad change and keep the good ones, let a script find the server that is different, and update a list of approved programs without approving a bad one.

## Start

```bash
~/development/security-plus-labs/ch11-change/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. Friday evening | Undoing one change with Git | 11.2 |
| 2. Three servers, one is different | A script that checks a baseline | 11.3 |
| 3. Run it twice | A script that can safely run again | 11.3 |
| 4. After patch night | The allow list after an update | 11.2 |

Policies (11.1) have no case, because they are written, not typed into a machine.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 35 MB of disk, and never more than 256 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
