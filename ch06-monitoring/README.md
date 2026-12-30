# Chapter 6: watching the network

After this lab you can find one break-in among many wrong passwords, an attacker in recorded traffic, and an infected computer that the virus scanner missed. You can also repair an alarm that goes off for nothing.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch06-monitoring`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The lucky guess | Reading a sign-in log | 6.6 |
| 2. Slow since ten o'clock | Reading recorded traffic | 6.4, 6.5 |
| 3. Nine gigabytes | Finding a pattern in lists of connections | 6.2, 6.5 |
| 4. The alarm that cries wolf | Improving a detection rule | 6.3 |

Physical threats (6.1) have no case, because they are doors and cameras. Attacks that flood a network have none either: a tiny one shows nothing, and a real one could disturb your own network.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 160 MB of disk, and never more than 448 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
