# What the next exam adds to chapter 10

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## Your logo next to your mail

New exam: 4.1

**BIMI** shows a company's logo beside its mail in the inbox. You publish it as one more record in DNS, like the three from cases 1 and 2.

It only works when DMARC is strict: `quarantine` or `reject`. With `p=none`, as at the start of case 1, no logo. Some mail companies also ask for a certificate that proves the logo is yours.

BIMI stops nothing by itself. It is a reward for doing DMARC well, and it helps people to recognise real mail. The three to know for your exam are still SPF, DKIM and DMARC.

*Try it:* a company has a logo record and `p=none`, but nobody sees the logo. What comes first? (Strict DMARC, after checking who really sends.)

## Files that anybody can read

New exam: 2.4

Your exam calls case 3 a misconfiguration. The new list also gives it a name of its own: **public object storage**. That shows how often it happens.

Amazon now blocks public access to new storage unless somebody turns that off. Older storage can still be open, and people still turn it off "for a moment", as the designer did.

## More than one cloud

New exam: 3.1

**Multicloud** means using two or more cloud companies at once. One can fail without stopping you, and you depend less on one price list. But:

- each has its own words and rules, so mistakes are easier;
- you need accounts, logs and alarms for each of them;
- your people have to know them all.

It doesn't make you safer by itself. It gives you more to look after.

## Somebody who keeps looking

New exam: 4.3

You found the open storage by hand. A company with a thousand of them can't. **Cloud security posture management** (CSPM) compares all settings with good rules, all the time, and in several clouds at once. It would have reported the star in case 3 soon after the designer saved it.

It looks at **settings**. It doesn't see a stolen password that is used in the normal way. For that you need the logs.

*Try it:* a report says "storage is public". Is that always wrong? (No. The logo should be public. So write down which ones may be, and why.)

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [BIMI Group: questions and answers](https://bimigroup.org/faqs-for-senders-esps/)
- [Amazon: blocking public access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)
- [Amazon: posture management](https://aws.amazon.com/security-hub/faqs/)
