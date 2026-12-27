# Chapter 6: watching the network

After this lab you can find one break-in among many wrong passwords, an attacker in recorded traffic, and an infected computer that the virus scanner missed. You can also repair an alarm that goes off for nothing.

## Start

```bash
~/development/security-plus-labs/ch06-monitoring/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. The lucky guess | Reading a sign-in log | 6.6 |
| 2. Slow since ten o'clock | Reading recorded traffic | 6.4, 6.5 |
| 3. Nine gigabytes | Finding a pattern in lists of connections | 6.2, 6.5 |
| 4. The alarm that cries wolf | Improving a detection rule | 6.3 |

Physical threats (6.1) have no case, because they are doors and cameras. Attacks that flood a network have none either: a tiny one shows nothing, and a real one could disturb your own network.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 160 MB of disk, and never more than 448 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
