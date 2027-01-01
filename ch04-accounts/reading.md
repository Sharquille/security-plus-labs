# What the next exam adds to chapter 4

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## Passkeys

New exam: 4.5

FIDO2 and WebAuthn are standards for signing in without a password. A **passkey** is that idea, made easy. In case 4 you used a key pair instead of a password, and a passkey is also a key pair. The website gets the public key. Your phone, computer or security key keeps the private one, and opens it with your finger, your face or a PIN.

A passkey belongs to one website. On a false website it simply doesn't work, so there is nothing to give away.

Many passkeys are copied between your own devices through an account, such as the one of your phone's maker. That is handy, but then that account needs good protection too.

**Backup codes** are for the day you lose the device. Each works once. Print them or keep them in a password manager, and never in the same mailbox that they protect.

## Getting around the second factor

New exam: 2.5

A second factor stops most stolen passwords, but attackers know ways around some kinds:

- They send **question after question** to your phone at night, until you press "yes". This is push bombing, or MFA fatigue.
- They take over your **phone number**, so the text messages reach them.
- They **steal the session**: the code in the browser that says "already signed in".

Typing a number that you see on the sign-in screen helps against the first. Passkeys and security keys help against the first two, because there is no "yes" to press and no text message.

*Try it:* somebody gets a sign-in question at 03:00 and presses "no". Are you done? (No. The attacker already has the password, so change it.)

## Rights that end by themselves

New exam: 3.2, 4.5

- **Just-in-time access:** you ask for administrator rights, get them for an hour, and lose them again. A stolen account is then usually an ordinary one.
- **Emergency access:** one or two strong accounts for the day when normal sign-in is broken. Lock the password away, test it sometimes, and let every use raise an alert.
- **Access review:** a few times a year, each manager looks at a list of who may do what, and removes what isn't needed. It finds **privilege creep**: people who changed jobs and kept their old rights. That was case 2.

## Accounts for programs

New exam: 3.2

A program needs an account too. Often its password never changes, because nobody dares to touch it. In a Windows domain, a **group managed service account** (gMSA) solves that. The domain controller makes the password and changes it, every 30 days unless you choose otherwise. The allowed servers fetch it by themselves, and no person needs to know it.

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [CISA: phishing-resistant MFA](https://www.cisa.gov/sites/default/files/publications/fact-sheet-implementing-phishing-resistant-mfa-508c.pdf)
- [NIST SP 800-63B-4](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B-4.pdf)
- [Microsoft: service accounts](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-service-accounts)
