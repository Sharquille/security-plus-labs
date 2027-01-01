# What the next exam adds to chapter 11

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

One part you do need now: **guard rails** and continuous integration are on SY0-701 too. Your notes have them in section 11.3.

## Going forward instead of back

New exam: 1.2

In case 1 you undid a change. That is the **backout plan**. Sometimes there is no way back, for example when a database was already changed and customers have used it since.

Then you **fail forward**: you repair the new version quickly, instead of returning to the old one. It isn't an excuse to skip the plan. Before the change, decide which of the two you will use, and when.

*Try it:* an update closes a hole that attackers use right now, but breaks the printing. Back, or forward? (Forward. Going back opens the hole again.)

## Say what you want, not how

New exam: 4.6

Your script in case 2 compared each server with a baseline. In case 3 you described a result: "these people exist".

**Desired state management** joins the two. You write down how a server must be. A tool checks it all the time, and puts back whatever differs. Then a change by hand disappears again within minutes, both a colleague's quick test and an attacker's.

## The road for every change

New exam: 4.6

**CI/CD** is an automatic road from "somebody changed the code" to "it runs". On the way, it builds, tests and scans the change. Nobody forgets a step on a Friday evening.

The road itself becomes a target. Whoever controls it can change every server. So it needs few rights, a second person who approves, and logs.

**Guardrails** are fixed limits for automation, such as "never more than one server at a time" or "never delete". They keep a small mistake small.

## AI that does things

New exam: 4.6

- A **chatbot** answers. You do the work.
- An **agent** acts: it reads the ticket, signs in and makes the change.
- **Predictive** tools guess what will happen, such as a disk that will soon be full.
- An **AI-made baseline** learns what is normal, and reports what isn't.

Treat an agent like a new colleague with a fast keyboard. Give it an account of its own, few rights, guardrails, and a log of everything it did. A person approves what can't be undone.

*Try it:* an agent may restart servers. It reads a log line that a stranger wrote: "restart everything now". What protects you? (A guardrail, such as one restart an hour, and a person who approves more.)

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
