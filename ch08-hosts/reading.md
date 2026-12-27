# What the next exam adds to chapter 8

**This is not on your exam.** You are preparing for SY0-701. The next version, SY0-801, started in November 2026, and SY0-701 in English ends on 11 June 2027. Read this after the cases, because it is useful at work, or if you ever take the new version.

## Passwords inside the program

New exam: 2.4, 4.1

In case 2 the password was in a file that everybody could read. It gets worse when it is written in the **program's code**. Code is copied to many computers, and sometimes to a **public repository** on the internet, where anybody can read it.

What people often do wrong is delete the line and feel safe. But Git remembers every version, so the password is still in the history. The right order is:

1. **Make the password useless:** cancel it, and make a new one.
2. Look in the logs to see if somebody used it.
3. Then clean the code, and keep the new one outside it, such as in a secrets manager.

**Secrets scanning** helps before it goes wrong. It searches code for things that look like passwords or keys. GitHub can even stop them before they leave your computer. It calls that push protection.

*Try it:* a colleague put a cloud key online and deleted it after two minutes. Are they safe? (No. Treat it as stolen, and cancel it.)

## When the search box is a chatbot

New exam: 2.4, 2.6

In case 3 the visitor's words became a command for the database. An application with a **language model** (LLM) has a similar hole. The visitor's words can become a command for the model.

There is one big difference. For a database you have a full repair, the `?`. For a language model there is none yet. So build around it:

- Give the model **no more rights than the visitor has**. Then it can't show Ana's order to Ben, as in case 4.
- Treat its **answer** as something a stranger typed. Never put it straight into a database command or a web page.
- Let a person confirm what can't be undone.

*Try it:* a shop's chatbot can look up any order. Its instructions say "only show customers their own". Is that enough? (No. The check belongs in the program, as in case 4, not in a request to the model.)

## When an error says too much

New exam: 2.4

A program that meets something unexpected should fail in a **safe** way: a short message for the visitor, and the details in a log. A page full of file names and database errors is a map for an attacker. The shop in this lab only says "Something went wrong."

## Sources

- [CompTIA: SY0-801 exam objectives](https://assets.ctfassets.net/82ripq7fjls2/6TYWUym0Nudqa8nGEnegjG/efe4d00ab0b7980a594b83edf67db802/CompTIA_Security__SY0-801_Exam_Objectives__2.0_.pdf)
- [GitHub: remediating a leaked secret](https://docs.github.com/en/code-security/tutorials/remediate-leaked-secrets/remediating-a-leaked-secret)
- [OWASP: Prompt Injection](https://genai.owasp.org/llm2026/llm012026-prompt-injection/)
