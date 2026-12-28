# Chapter 3 on Windows: the shop's certificate

After this lab you can find out why a browser refuses a website, and give the website the right certificate, with the mouse, on a Windows Server.

## Start

```bash
~/development/security-plus-labs/ch03-windows/lab.sh
```

That lists the case and the few commands there are. Add `case 1` to start it, and then `screen` to open Windows in your browser. It takes 15 to 20 minutes.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. The warning this morning | Reading a certificate, and choosing the right one | 3.5 |

Windows is signed in already, and starts the same way every time: nothing you do in it is kept. Keys with Command stay on your Mac, except Command and V, which types in Windows what you copied.

## What it needs

- A server that you reach with `ssh`, with Docker 28 or newer and `/dev/kvm`. It is the server called `eve-ng` in your SSH settings. For another: `LAB_SERVER=name ./lab.sh case 1`
- There, about 15 GB of disk. Windows uses at most 4.7 GB of memory, and starts only if 6 GB is free. It runs alone: when it starts, the other labs stop.
- A disk with your own Windows Server 2022, and the disc with drivers that QEMU has for Windows. This folder contains no part of Windows.

## Make the Windows for it, once

First run `./lab.sh build`, which sends this lab to the server. Then, on the server:

```bash
~/chapter-labs/ch03-windows/windows/make.sh DISK DRIVERS
```

It copies the disk to `~/windows-labs` there, and only reads the original. In the copy it sets up a website, a small invented company with accounts, and an account that signs in by itself. It needs none of your passwords. The labs of chapters 4, 8 and 9 on Windows use the same copy.

If your Windows is a trial version, the copy starts a new period of 180 days. When that has ended, run `make.sh` again. The original keeps its own count of how often that is allowed, so this works every time.

## Is it safe?

Windows in this lab can't reach your network or the internet, and nothing can reach it. The copy was on the internet once, for a minute, to register its trial with Microsoft. Its screen has no port on the server. SSH brings it to your own computer, for as long as its tab is open. The lab's own account and certificates are worth nothing outside it.

## What it leaves behind

`./lab.sh stop` deletes the machine, and `./lab.sh remove` deletes the image too. If you forget, it stops by itself, one hour after you closed its tab, and always after 8 hours. The prepared Windows stays on the server in `~/windows-labs`, for the next time.
