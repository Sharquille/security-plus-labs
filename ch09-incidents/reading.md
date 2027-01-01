# What the next exam adds to chapter 9

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## Talking to the attacker

New exam: 4.7

The new list names **negotiation** as a part of handling an incident. In case 3 you didn't need it, because you had a good backup.

You are not the one who negotiates. Management decides, with lawyers, the insurance company and the police. Your part is to give them facts:

- What can we restore, and how long does it take?
- Was data also **copied**? A backup brings files back, but doesn't stop somebody from publishing them.
- Do the police or researchers already have a key for this ransomware? Sometimes they do.

Paying doesn't promise that you get everything back.

## Who must be told?

New exam: 4.7

Some reports are a choice, and others are the law. How fast you must report depends on the country, the kind of data and the contracts. So the list of **who, how fast, and who calls** has to be ready before the incident. Think of managers, customers, the police, the privacy authority and the insurance company.

*Try it:* it is Saturday, and customer data leaked. You find the authority's address, but nobody knows who may send the report. What was missing? (A name in the plan, and a second name for when the first is away.)

## The report afterwards

New exam: 4.7

A **post-incident report** says what happened, when, what it cost, and what will change. Your timeline from case 1 is its heart. Good reports ask "why could this happen?" and not "whose fault is it?" Otherwise people hide their mistakes next time. Every change in it gets a name and a date.

## Backups that nobody can change

New exam: 3.4

Attackers look for the backups first. An **immutable** backup can't be changed or deleted until its date has passed, not even by an administrator. That is why a stolen administrator account can't destroy it.

It doesn't replace testing. A backup of files that were already locked is also kept perfectly.

## Three ways to describe an attack

New exam: 5.5

| Model | Asks | Use it to |
| --- | --- | --- |
| Cyber Kill Chain | How far did they get? Seven steps, in order | See where you could have stopped them |
| MITRE ATT&CK | What did they do, and how? A big table of methods | Check which methods your alerts miss |
| Diamond Model | Who, with what, from where, against whom? | Connect incidents that may belong together |

*Try it:* two shops were attacked from the same address, with the same program. Which model helps to connect them? (The Diamond Model.)

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [CISA: StopRansomware Guide](https://www.cisa.gov/sites/default/files/2025-03/StopRansomware-Guide%20508.pdf)
- [MITRE ATT&CK: questions and answers](https://attack.mitre.org/resources/faq/)
