# Security+ labs

One small practice lab for each finished chapter of CompTIA Security+ (SY0-701). Something is wrong in every case. You look at the evidence, repair it, and the lab checks your work.

| Chapter | Lab | Cases |
| --- | --- | --- |
| 2 | [Attacks, tricks and malware](ch02-attacks/README.md) | 3 |
| 3 | [Locks, keys and certificates](ch03-crypto/README.md) | 4 |
| 3 | [On Windows: the shop's certificate](ch03-windows/README.md) | 1 |
| 4 | [Accounts and access](ch04-accounts/README.md) | 5 |
| 4 | [On Windows: people and their accounts](ch04-windows/README.md) | 2 |
| 5 | [The network and its walls](ch05-network/README.md) | 3 |
| 6 | [Watching the network](ch06-monitoring/README.md) | 4 |
| 7 | [Finding and repairing weaknesses](ch07-scanning/README.md) | 3 |
| 8 | [Servers and web applications](ch08-hosts/README.md) | 4 |
| 8 | [On Wi-Fi: who may join](ch08-wifi/README.md) | 3 |
| 8 | [On Windows: the shared folder](ch08-windows/README.md) | 1 |
| 9 | [When it went wrong](ch09-incidents/README.md) | 3 |
| 9 | [On Windows: who did it?](ch09-windows/README.md) | 1 |
| 10 | [Mail and the cloud](ch10-mail-cloud/README.md) | 3 |
| 11 | [Changing things safely](ch11-change/README.md) | 4 |

Chapter 1 has no lab, because there is nothing in it to do on a machine.

## Start

You need Docker 28 or newer, on this computer or on a server that you can reach with `ssh`. In this folder, type:

```bash
./page.sh
```

That opens a page in your browser with all chapters and your progress. Each case has a complaint, then a few tasks, one at a time. Each says which program to use and what its options do, and you write the command yourself. Stuck? **Show what to type** gives the full command, and many tasks have a hint. The page counts both as help, so "solved without help" means that you can do it alone. The page checks your work, explains what happened, shows other ways to do it, and opens the next case. You type the commands in the Terminal, next to it. On a Mac, the button **Open the Terminal** opens it on the right machine. When you start another case or stop a lab, the windows from that button close if nothing runs in them. Your own windows stay open. The page needs Python 3, listens only on this computer, and stops by itself after 8 hours without use. To stop it earlier, type `./page.sh stop`.

You can look up a command yourself, and that doesn't count as help. Try it once with `ssh`, on a lab's machine:

1. Type `man ssh`, and press Enter. The manual opens. Read on with the arrow keys.
2. To find a word, type a slash and the word, such as `/port`, and press Enter. The line with that word moves to the top.
3. Press `n` to go to the next place with that word.
4. Press `q` to close the manual.

If a command is two words, such as `git log`, put a dash between them: `man git-log`. Small programs, such as `grep`, only have a short text, and there is nothing to close. The Windows labs don't have manuals.

**Match the words**, under each chapter, has questions like those of the exam: which word belongs to which description? You get six words at a time, and other ones each time.

The other ways go from step by step to the most efficient, and say when each is useful. Compare them with what you did. They only appear when a case is solved.

Some cases have a recording of network traffic. The button **Open in Wireshark** gets it from the lab, wherever that runs, and opens it on this computer. [Wireshark](https://www.wireshark.org) is free. You can do every case without it too, with `tcpdump` in the lab.

Four labs are on a real Windows Server, and you do them with the mouse. The button **Open Windows** opens its screen in a new tab. They need a server with a copy of your own Windows, and [the first one's page](ch03-windows/README.md) says how to make that. Windows needs much memory, so it runs alone: when it starts, the other labs stop, and it stops when you start another lab.

Your progress is in a small file called `.progress` in each lab. Git leaves it out, and `remove` keeps it. To start a lab from zero, delete that file.

## Without the page

Everything works in the Terminal alone too, and counts for the same progress:

```bash
./ch02-attacks/lab.sh
```

That lists the cases and the commands. Add `case 1` to start the first one, `show 3` for the full command of task 3, `ways` to see other ways after you solved it, and `wireshark` to open its recording. Each lab's own page says how much disk and memory it uses, and what it leaves behind. Chapters 3 and 5 can also be opened as a map in EVE-NG.

## Which exam?

The cases train SY0-701. In English, that exam ends on 11 June 2027. The next one, SY0-801, started in November 2026. Each lab has a short text about what the new one adds to that chapter. It is kept apart, because it isn't on SY0-701:

```bash
./ch02-attacks/lab.sh read
```

## The exam's practical questions

SY0-701 has at most 90 questions in 90 minutes, and you pass with 750 on a scale from 100 to 900. Most are multiple choice. Some are practical: [CompTIA says](https://www.comptia.org/en/blog/what-is-a-performance-based-question/) that you solve a problem in a simulation, such as a firewall, a network diagram or an operating system. Any way that gives the right result counts, and some give points for a part of the answer.

CompTIA doesn't publish what they are about. Schools name the kinds below, and these cases train the same skills:

| Kind of question | Practise it with |
| --- | --- |
| Put firewall rules in order | Chapter 5, all cases |
| Read a log, and say what happened | Chapter 6, chapter 9, chapter 9 on Windows |
| Give people the right access, and no more | Chapter 4, chapter 8 case 2, chapters 4 and 8 on Windows |
| Harden a server, and choose safe protocols | Chapter 8 case 1, chapter 3, chapter 3 on Windows |
| Read a scan, and decide what comes first | Chapter 7 |
| Set up safe Wi-Fi with RADIUS, and find a false access point | Chapter 8 on Wi-Fi |
| Match words with descriptions | **Match the words**, under each chapter on the page |

VPN has no case, because it needs more equipment than these small labs have. Its words are under chapter 5.

## Is it safe?

The keys and certificates are made for practice while the lab is built, and are worth nothing outside it. No lab has a connection to your network or the internet. The page answers only on this computer. Somebody with an account of their own on the same computer could open it too, while it is on.
