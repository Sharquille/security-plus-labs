# Chapter 4 on Windows: people and their accounts

After this lab you can end every account of somebody who left, and make a rule that locks an account after wrong passwords, with the mouse, on a Windows Server.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch04-windows`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. Then type `./lab.sh screen` to open Windows in your browser. For another case, change the number. Each case takes 15 to 20 minutes. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. The last Friday | Ending accounts in Active Directory | 4.1, 4.4, 4.5 |
| 2. Two hundred guesses | Putting a rule in the right place with Group Policy | 4.4, 4.5 |

Windows is signed in already, and starts the same way every time: nothing you do in it is kept. Keys with Command stay on your Mac, except Command and V, which types in Windows what you copied.

## What it needs

The same prepared Windows as chapter 3, on a server that you reach with `ssh`. [The page of that lab](../ch03-windows/README.md) says how to make it, once for all labs. Windows runs alone: when it starts, the other labs stop. It uses at most 4.7 GB of memory there, and starts only if 6 GB is free.

## Is it safe?

Windows in this lab can't reach your network or the internet, and nothing can reach it. The company, its people and their passwords are invented, and worth nothing outside the lab.

## What it leaves behind

`./lab.sh stop` deletes the machine, and `./lab.sh remove` deletes the image too. If you forget, it stops by itself, one hour after you closed its tab, and always after 8 hours.
