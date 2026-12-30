# Chapter 10: mail and the cloud

After this lab you can stop others from sending mail in your name, change a signing key without losing mail, and close a cloud storage that everybody can read.

## Start

In a terminal, go to this folder, `ch10-mail-cloud`, and type:

```bash
./lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. Mail in our name | SPF and DMARC | 10.9 |
| 2. The broken seal | DKIM and its keys | 10.9 |
| 3. The open storage | Rules for cloud storage | 10.4 |

Virtual machines and networks (10.1 to 10.3) and phones and small devices (10.5 to 10.8) have no case. They need equipment that this small lab doesn't have.

Add `read` instead of `case 1` for a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## What it needs

Docker 28 or newer, about 140 MB of disk, and never more than 256 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
