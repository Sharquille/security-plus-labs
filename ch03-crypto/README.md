# Chapter 3: locks, keys and certificates

After this lab you can show what encryption hides and what it doesn't, tell a damaged file from one that was changed on purpose, replace a bad certificate, and deal with a stolen key.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch03-crypto`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Each case takes 10 to 25 minutes. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. What the wire gives away | Reading recorded traffic, with and without encryption | 3.1, 3.4 |
| 2. The update that was changed | Hashes and digital signatures | 3.3 |
| 3. The browser says no | Certificate names, requests and signing | 3.5 |
| 4. The stolen key | Revoking a certificate and publishing the list | 3.5 |

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

This lab also has [a live map of its machines](eve/README.md), for people who have EVE-NG Pro. Without it you miss only the map. Every case works the same in Docker.

## What it needs

Docker 28 or newer, about 100 MB of disk, and never more than 192 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
