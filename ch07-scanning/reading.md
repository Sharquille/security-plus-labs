# What the next exam adds to chapter 7

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## A name is not a score

New exam: 2.1

Two short words that are easy to mix up:

- **CVE** is a **name**. Each known weakness gets a number, so everybody means the same one.
- **CVSS** is a **score** from 0 to 10. It says how serious the weakness is.

The people who make CVSS say it themselves: the basic score alone isn't the risk. It doesn't know if attackers use the weakness now (threat), or what the machine means to you (environment). In case 2 you added those two by hand.

A threat also has a **life cycle**. First somebody finds the weakness, then there is an update, then a ready-made attack that anyone can use. So the same weakness can be calm in May and urgent in June, with the same basic score.

## Knowing what you have

New exam: 4.3

You can only scan what you know about. Two sorts of tool fill the gaps:

- **IPAM** (IP address management) is the list of all addresses: which is free, which is used, and by what. An address that answers but isn't on the list is a question. That was case 1.
- **CSPM** (cloud security posture management) keeps looking at your cloud settings, and reports mistakes such as a storage that everybody can read. A normal scan of machines misses those, because a setting isn't a machine.

*Try it:* a scan of all known servers finds nothing, but customer data leaks from a cloud storage. Which tool would have warned you? (CSPM.)

## Reading a penetration test report

New exam: 4.3

One day somebody gives you such a report and asks "what now?" Read it in this order:

1. **Scope.** What did they test, and what not? "Nothing found" means nothing if the till wasn't in it.
2. **The path.** Which findings together got them in? Three small ones in a row can be worse than one big one.
3. **The proof.** Can you repeat each step? If you can't, you also can't show that the repair worked.
4. **For each finding:** who repairs it, by when, and who tests it again.

Start with the finding that **breaks the path**, even if its score isn't the highest.

*Try it:* the path is: an old guest account, then a file with a password, then the database. You can repair one thing tonight. Which one? (The guest account. It is quick, and without it the path never starts. Then change that password too.)

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [FIRST: CVSS 4.0 specification](https://www.first.org/cvss/specification-document)
