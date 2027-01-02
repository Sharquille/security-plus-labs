# Security+ labs

You read about certificates, firewalls and phishing. Here you get a broken one and repair it.

These are 45 small practice cases for CompTIA Security+ (SY0-701). Each starts with a complaint, such as a website that browsers refuse or an account that should be closed. You look at the evidence, repair the fault on a real machine, and the lab checks your work.

![The page for a case about a file server: the complaint, two tasks done, and the third task with the buttons Show what to type and Hint](images/case.webp)

*A case in your browser. You type the commands yourself, in a terminal next to it.*

## Start

You need [Docker](https://docs.docker.com/get-started/get-docker/) 28 or newer and Python 3, on a Mac or Linux. The labs were tested with Docker on a Linux server, started from a Mac. Docker Desktop should work too, but nobody has tried that yet.

1. Press the green **Code** button at the top of this page, then **Download ZIP**. Open the ZIP to get the labs' folder.
2. Start Docker.
3. Open a terminal. Type `cd` and a space, drag the labs' folder into the terminal, and press Enter.
4. Open the page with all the labs:

   ```bash
   ./page.sh
   ```

5. Choose a chapter on the page, and start its first case. New to this? Take chapter 2. The first start of a lab needs the internet and can take a few minutes.

If you use Git, `git clone https://github.com/Sharquille/security-plus-labs.git` replaces step 1.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./page.sh` in step 4, with that computer's name.

## How a case works

1. Read the complaint. It's what a colleague or customer thinks is wrong, and that may not be true. Then press **Start this case**.
2. Do the tasks, one at a time. The first line says what to do. Below it is which program to use, and what its options do.
3. Write the command yourself, in a terminal. On a Mac, the button **Open the Terminal** opens one on the right machine. On Linux, type the command that the page shows.
4. Press **Check my work**. If something is still missing, the page says what. When the case is solved, it explains what happened, and shows other ways to do it.

Stuck? Many tasks have a hint, and **Show what to type** gives the full command. The page counts both as help, so "solved without help" means that you can do it alone.

You can also look up a command, and that doesn't count as help. On a lab's machine, type `man ssh` for the manual of `ssh`. The arrow keys scroll, `/port` and Enter finds the word "port", and `q` closes it. The Windows labs have no manuals.

**Match the words**, under each chapter, trains the words of the exam. **Exam-style tasks**, below the chapters, has six tasks like the exam's hands-on questions, which you do on the page without starting a lab.

**Practice exam**, at the bottom of that list, has 90 questions in 90 minutes, divided over the five domains like SY0-701. Three of them are hands-on tasks. Afterwards you see your result per domain, why each answer is right, and which course sections to read again. Take it without notes: the first result tells you most.

Some cases have a recording of network traffic. **Open in Wireshark** opens it on your computer, if you have [Wireshark](https://www.wireshark.org). You can do every case without it, with `tcpdump` in the lab.

## The labs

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
| 9 | [When it went wrong](ch09-incidents/README.md) | 4 |
| 9 | [On Windows: who did it?](ch09-windows/README.md) | 1 |
| 10 | [Mail and the cloud](ch10-mail-cloud/README.md) | 3 |
| 11 | [Changing things safely](ch11-change/README.md) | 4 |

The chapter numbers follow the course I study with. The exam has numbers of its own, and each case names the exam topics it trains. Chapter 1 has no lab, because there is nothing in it to do on a machine.

Chapters 3 and 5 also have a live map of their machines, for people who have EVE-NG Pro. Without it you miss only the map. Every case works the same in Docker.

## The Windows labs

Four labs run on a real Windows Server, and you do them with the mouse. They need a Linux server and a Windows of your own, so start with the other eleven. [The first Windows lab](ch03-windows/README.md) says how to set it up.

## Stop

The page has a **Stop** button for the lab that is on. To stop the page itself, type:

```bash
./page.sh stop
```

If you forget, the labs and the page stop by themselves after 8 hours. Your progress stays in a small file called `.progress` in each lab. Delete that file to start a lab from zero.

## Without the page

Every lab works in the terminal alone, and counts for the same progress. Type this to see its cases and commands:

```bash
./ch02-attacks/lab.sh
```

Each lab's own page says how much disk and memory it uses, and how to remove it.

## Which exam?

The cases train SY0-701. In English, that exam ends on 11 June 2027. The next one, SY0-801, started in November 2026. Most labs have a short text about what it adds to their chapter. Skip it if you take SY0-701. The page doesn't show it:

```bash
./ch02-attacks/lab.sh read
```

SY0-701 has at most 90 questions in 90 minutes. Some are practical: [CompTIA says](https://www.comptia.org/en/blog/what-is-a-performance-based-question/) that you solve a problem in a simulation, such as a firewall, a network diagram or an operating system. CompTIA doesn't publish what they are about. Schools name the kinds below, and these cases train the same skills:

| Kind of question | Practise it with |
| --- | --- |
| Place devices on a network diagram | **Exam-style tasks**, 1 |
| Put firewall rules in order | Chapter 5, all cases; **Exam-style tasks**, 2 |
| Read a log, and say what happened | Chapter 6, chapter 9, chapter 9 on Windows; **Exam-style tasks**, 3 |
| Give people the right access, and no more | Chapter 4, chapter 8 case 2, chapters 4 and 8 on Windows |
| Harden a server, and choose safe protocols | Chapter 8 case 1, chapter 3, chapter 3 on Windows |
| Read a scan, and decide what comes first | Chapter 7 |
| Set up safe Wi-Fi with RADIUS, and find a false access point | Chapter 8 on Wi-Fi; **Exam-style tasks**, 4 |
| Put the steps of a process in order | **Exam-style tasks**, 5 |
| Match an attack with its defence | **Exam-style tasks**, 6 |
| Match words with descriptions | **Match the words**, under each chapter on the page |

VPN has no case, because it needs more equipment than these small labs have. Its words are under chapter 5.

## Is it safe?

No lab has a connection to your network or the internet while you use it. The keys, passwords and certificates are made for practice, and are worth nothing outside the labs. The page answers only on your own computer. Somebody with an account on that same computer could open it too, while it is on.

Did you find something that could harm the person who runs a lab? [Report it privately](SECURITY.md).

## Credits

Built by Sharquille Andrew, with Claude Opus 5.6 (Anthropic).

CompTIA and Security+ are trademarks of CompTIA. This project isn't made or approved by CompTIA, and it contains no real exam questions.

## Licence

Copyright 2026 Sharquille Andrew. You may use, change and share this project under the [Apache License 2.0](LICENSE). It comes with no guarantee. It contains no part of Windows. The typefaces Newsreader, Karla and JetBrains Mono have [their own licence](page/fonts/OFL.txt).
