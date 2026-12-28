# Security+ labs

One small practice lab for each finished chapter of CompTIA Security+ (SY0-701). Something is wrong in every case. You look at the evidence, repair it, and the lab checks your work.

| Chapter | Lab | Cases |
| --- | --- | --- |
| 2 | [Attacks, tricks and malware](ch02-attacks/README.md) | 3 |
| 3 | [Locks, keys and certificates](ch03-crypto/README.md) | 4 |
| 4 | [Accounts and access](ch04-accounts/README.md) | 5 |
| 5 | [The network and its walls](ch05-network/README.md) | 3 |
| 6 | [Watching the network](ch06-monitoring/README.md) | 4 |
| 7 | [Finding and repairing weaknesses](ch07-scanning/README.md) | 3 |
| 8 | [Servers and web applications](ch08-hosts/README.md) | 4 |
| 9 | [When it went wrong](ch09-incidents/README.md) | 3 |
| 10 | [Mail and the cloud](ch10-mail-cloud/README.md) | 3 |
| 11 | [Changing things safely](ch11-change/README.md) | 4 |

Chapter 1 has no lab, because there is nothing in it to do on a machine.

## Start

You need Docker 28 or newer, on this computer or on a server that you can reach with `ssh`. In this folder, type:

```bash
./page.sh
```

That opens a page in your browser with all chapters and your progress. Each case has a complaint, then a few tasks, one at a time, with hints if you are stuck. The page checks your work, explains what happened, shows other ways to do it, and opens the next case. You type the commands in the Terminal, next to it. On a Mac, the button **Open the Terminal** opens it on the right machine. When you start another case or stop a lab, the windows from that button close if nothing runs in them. Your own windows stay open. The page needs Python 3, listens only on this computer, and stops by itself after 8 hours without use. To stop it earlier, type `./page.sh stop`.

The other ways go from step by step to the most efficient, and say when each is useful. Compare them with what you typed. They only appear when a case is solved.

Some cases have a recording of network traffic. The button **Open in Wireshark** gets it from the lab, wherever that runs, and opens it on this computer. [Wireshark](https://www.wireshark.org) is free. You can do every case without it too, with `tcpdump` in the lab.

Your progress is in a small file called `.progress` in each lab. Git leaves it out, and `remove` keeps it. To start a lab from zero, delete that file.

## Without the page

Everything works in the Terminal alone too, and counts for the same progress:

```bash
./ch02-attacks/lab.sh
```

That lists the cases and the commands. Add `case 1` to start the first one, `ways` to see other ways after you solved it, and `wireshark` to open its recording. Each lab's own page says how much disk and memory it uses, and what it leaves behind. Chapters 3 and 5 can also be opened as a map in EVE-NG.

## Which exam?

The cases train SY0-701. In English, that exam ends on 11 June 2027. The next one, SY0-801, started in November 2026. Each lab has a short text about what the new one adds to that chapter. It is kept apart, because it isn't on SY0-701:

```bash
./ch02-attacks/lab.sh read
```

## Is it safe?

The keys and certificates are made for practice while the lab is built, and are worth nothing outside it. No lab has a connection to your network or the internet. The page answers only on this computer. Somebody with an account of their own on the same computer could open it too, while it is on.
