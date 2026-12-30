# Chapter 8: servers and web applications

After this lab you can remove what a server doesn't need, protect a file with a password in it, and repair two of the most common mistakes in web applications.

## Start

In a terminal, go to this folder, `ch08-hosts`, and type:

```bash
./lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The server that does too much | Removing what isn't needed | 8.1, 8.3, 8.7 |
| 2. A password for everyone | File rights, and forgotten copies | 8.2 |
| 3. The search box that says too much | SQL injection, and its repair | 8.8, 8.9 |
| 4. Somebody else's order | Checking who may see what | 8.8 |

Wireless networks (8.4 to 8.6) are in [this chapter's lab on Wi-Fi](../ch08-wifi/README.md).

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 70 MB of disk, and never more than 192 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
