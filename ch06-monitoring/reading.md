# What the next exam adds to chapter 6

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## The attacker uses your own tools

New exam: 2.3

In case 3 the virus scanner found nothing. One reason can be that there is nothing strange to find.

Many attackers bring no program. They use what is already there, such as PowerShell on Windows, or `curl` and `python` on Linux. Your notes call it **living off the land**. The new list names these tools as a way in of their own.

A list of bad files doesn't help, because the file is good. So look at **how** it is used:

- Does the bookkeeper's computer ever use PowerShell? Then why today?
- Did it start from a Word document?
- Did it call an unknown address right after?

For that you must know what is normal here. That is a **baseline**. You also need logs of the commands that were typed, not only of the programs that ran.

*Try it:* an alarm says "PowerShell started" 300 times a day, mostly for administrators. Switch it off? (No. Tune it, as in case 4: by who starts it, and from what.)

## Is there an Ana here?

New exam: 2.5

Before attackers guess passwords, they like to know which names exist. That is **user enumeration**. Many websites help them by accident:

- "This user doesn't exist" for one name, and "wrong password" for another.
- An answer that comes faster for names that don't exist.
- A "forgot password" page that says if it knows your mail address.

The repair is to give the **same answer** each time: "name or password is wrong". In a log, look for one address that tries many names, among them many that don't exist. In case 1 all the names existed. Somebody had probably done this first.

## When the log itself lies

New exam: 2.5, 4.8

An attacker with administrator rights can delete lines from a log, or change them. Signs of that are:

- a gap in the time, in a log that is normally never quiet;
- a line in one log that is missing in the other, such as the firewall's;
- a changed file date, or a changed fingerprint.

So send each line to **another machine** at once, one where the first machine's administrator can't delete anything. Then the lines that arrived before the break-in still tell the truth.

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [CISA: living off the land](https://www.cisa.gov/sites/default/files/2025-03/Joint-Guidance-Identifying-and-Mitigating-LOTL508.pdf)
