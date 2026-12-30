# Chapter 11: changing things safely

After this lab you can undo one bad change and keep the good ones, let a script find the server that is different, and update a list of approved programs without approving a bad one.

## Start

In a terminal, go to this folder, `ch11-change`, and type:

```bash
./lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. Friday evening | Undoing one change with Git | 11.2 |
| 2. Three servers, one is different | A script that checks a baseline | 11.3 |
| 3. Run it twice | A script that can safely run again | 11.3 |
| 4. After patch night | The allow list after an update | 11.2 |

Policies (11.1) have no case, because they are written, not typed into a machine.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 35 MB of disk, and never more than 256 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
