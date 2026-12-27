# What the next exam adds to chapter 3

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## End-to-end encrypted messages

New exam: 3.2

In case 1 you saw that TLS hides traffic on the way. But TLS ends at the server. The server opens each message, and may store it in a form that it can read. So the company that runs the server can read it too, and so can anyone who breaks in there.

With **end-to-end encryption**, only the sender's and the receiver's devices have the keys. The server passes on a closed envelope.

| Question | TLS only | End-to-end |
| --- | --- | --- |
| Can somebody on the same Wi-Fi read it? | No | No |
| Can the server read it? | Yes | No |
| Can somebody with the unlocked phone read it? | Yes | Yes |

It doesn't hide everything. The server usually still knows **who** wrote to whom, and when. That is metadata.

It also has a price for companies. They can't search the messages for secrets that leak out, and may not be able to show them when the law asks. So a company has to choose, and write the choice down.

*Try it:* a shop wants to discuss a break-in, and the attacker may be reading the company's mail. What do you suggest? (An end-to-end encrypted app that was agreed on before, not the mail server that may be open.)

## What stays the same

New exam: 1.3

The rest of this chapter hardly changes. Keys, certificates, revocation lists, signatures, hashes and salts are all still there. Some names from your exam are gone from the new list, such as TPM, HSM, steganography, key stretching and blockchain. **You still need them**, because SY0-701 asks for them.

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
