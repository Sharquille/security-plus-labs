# Chapter 9: when it went wrong

After this lab you can build a timeline from clocks that don't agree, save evidence before it disappears, bring back files without paying, and follow an intruder through the logs of six Windows computers.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch09-incidents`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. Which came first? | A timeline from several logs | 9.1, 9.2 |
| 2. The program on port 4444 | Saving evidence, and who had it | 9.1, 9.3 |
| 3. Pay, or restore? | Choosing a good backup, and closing the way in | 9.1, 9.5 |
| 4. Only the file server | Following an intruder back through Windows logs | 9.1, 9.2, 9.3 |

Case 4 needs no Windows. The lab makes its logs as tables, with the event numbers and types of sign-in that Windows uses. The people and addresses are invented. For the real Event Viewer, see [this chapter's lab on Windows](../ch09-windows/README.md).

Spare locations and spare power (9.4) have no case, because they are buildings and contracts.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 25 MB of disk, and never more than 128 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
