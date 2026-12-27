# What the next exam adds to chapter 5

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## A second road to your equipment

New exam: 3.2

In case 3 the office managed the firewall through the same network that the firewall protects. What if that network is down, or an attacker is in it?

**Out-of-band management** is a separate road, only for managing equipment. It can be a network of its own, or a small device with a mobile connection. Two reasons:

- You can still reach a router when the normal network is broken, perhaps by your own change.
- An attacker in the normal network can't even see the sign-in page.

*Try it:* you change a firewall rule from home, and lock yourself out. What would have helped? (A second road, or a rule that undoes itself if you don't confirm it.)

## Protection that comes to the user

New exam: 3.2

In the past, people worked in the office, and the firewall stood at the office door. Now they work from home, and use programs in the cloud. Sending all that traffic through the office first is slow.

A **Security Service Edge** (SSE) puts the checks in the cloud, close to the user. It checks who you are, filters websites, and lets you reach only the programs you may use.

Your exam uses the name **SASE**. The two differ by one part: SASE is SSE **plus** the network connection between the offices (SD-WAN). Learn SASE for your exam.

## Is this laptop healthy?

New exam: 3.2, 4.1

**Zero Trust** asks at each door: who are you? The new list also puts weight on the **device**:

- **Inventory:** do we know this laptop at all?
- **Health** (or posture): is it updated, encrypted, and running its protection?

The right person on a sick laptop gets less access, or none, until it is repaired.

*Try it:* the password is right, and so is the second factor, but the laptop missed a year of updates. Let it in? (Only to the page where it gets its updates.)

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
