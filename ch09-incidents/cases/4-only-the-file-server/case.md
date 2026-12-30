# Only the file server

sections: 9.3, 9.2, 9.1
objectives: 4.9 Operating system-specific security logs; 4.8 Root cause analysis; 4.8 Containment
new exam: 4.8

## Complaint

"The virus scanner found a strange program on our file server last night, on **28 December**. I have set up that server from scratch, and it's clean now. The other Windows computers gave no alarm. So the intruder is gone, and we can stop looking. Right?"

## Your job

The logs of six Windows computers are on the analyst's computer. Somebody made a table of each one, with one line per event, so you can read them on Linux.

1. Go to the analyst's computer, in this window. The line will then start with `analyst:~#`: `./lab.sh shell analyst`
2. Look at the start of every table in the folder `windows` with `head`. `-n 3` shows three lines, and `*.csv` means every table there. The first line says what the columns are, with commas between them. A column that doesn't fit an event stays empty: `head -n 3 windows/*.csv`
3. Find the services that were installed on the file server. A service is a program that runs by itself. Windows gives each kind of event a number, and this one is **7045**. Look for it with `grep` in `windows/FILES.csv`, the log of the file server. Type the number with a comma on both sides, so you don't find it inside a time: `grep ,7045, windows/FILES.csv`
4. Find out where the intruder came from. One of those two services was installed last night, and its account is in the third column, after `7045`. Use `grep` to look in the same log for that name, in place of NAME. **4624** means "signed in", and the last address on such a line is where it came from. It comes from the same address every night, except once. Remember that other address: `grep NAME windows/FILES.csv`
5. Find out where else it went from there. Look in all the tables with `grep` for three things in a row, with a comma between them. Start with the account, in place of NAME, then `3`, and then that address, in place of ADDRESS. The 3 is the type of sign-in, "over the network": `grep NAME,3,ADDRESS windows/*.csv`
6. Look up which computer has that address. It is one of our own. The list is `windows/computers.txt`, so use `grep` with the address in place of ADDRESS: `grep ADDRESS windows/computers.txt`
7. Find out how the intruder got into that computer. They were on it first. Type **10** means that somebody saw the screen from another computer, with Remote Desktop. Find `,10,` with `grep` in the log of that computer, with its name in place of COMPUTER. Our own addresses start with `10.9.`, so look for one that doesn't: `grep ,10, windows/COMPUTER.csv`
8. See what that outside address did before it got in. Look for that address, in place of OUTSIDE, with `grep` in the log of the same computer, in place of COMPUTER. **4625** means "wrong name or password": `grep OUTSIDE windows/COMPUTER.csv`
9. Type `exit`, so you are back on your own computer. Which account did the intruder use to get into the first computer? Give its name, in place of ACCOUNT: `./lab.sh check ACCOUNT`

## Hints

1. Task 3: The service from 21 December was installed in the middle of the day, by the administrator, for a printer. The other one was installed at night.
2. Task 4: The backup runs at one o'clock every night, from the computer that makes the backups. That is normal. Look for the line at another time.
3. Task 7: The administrator uses Remote Desktop too, during the day, from an address that starts with `10.9.`. That is normal.
4. Task 9: It isn't the account that you found on the file server. That one came later. You need the name on the line with `4624` and the outside address.

## Afterwards

The file server was the **last** stop, not the first. The intruder guessed the password of an office computer that could be reached from the internet with Remote Desktop. From there they went on to two other computers, with the account that makes the backups. Only one of the three gave an alarm.

Your boss cleaned one computer. The intruder still had the other two, and two accounts that worked.

These logs don't say how the intruder got the password of the backup account. Often it is still in the memory of a computer, or in a script on its disk. That is why one account that opens every computer is a risk.

**In a real job:** go back from the alarm, one sign-in at a time, until you find an address from outside. Then go forward again, and list every computer and account on the way. Take all of them off the network together. If you do it one by one, the intruder sees it and hides. The service here is called `PSEXESVC`. It belongs to PsExec, a tool from Microsoft that administrators use, and so do intruders. That is why a virus scanner often says nothing.

**On the exam:** who signed in, and who tried a wrong password, is in the **Security** log of Windows. A new service is in the **System** log. Finding the first cause is **root cause analysis**. Going from one computer to the next is **lateral movement**.

## Ways

### Go back from the alarm

When you have one alarm, and don't know yet how big the problem is.

- On **analyst**, find who installed the program: `grep ,7045, windows/FILES.csv`
- See where that account came from, with its name in place of NAME: `grep NAME windows/FILES.csv`
- Find the computer with that address, in place of ADDRESS: `grep ADDRESS windows/computers.txt`
- See who came in there from outside, with the computer's name in place of COMPUTER: `grep ,10, windows/COMPUTER.csv`

### Look at the front door first

When there are hundreds of computers. It finds every sign-in from an address that isn't yours, but it misses an intruder who was already inside.

- On **analyst**, take all sign-ins, and leave out your own addresses. `-v` means "not these", and a `-` is somebody at the keyboard itself: `grep ,4624, windows/*.csv | grep -v -e ',10\.9\.' -e ',-,'`

### Read the night as one story

When you know the night. Each log alone looks harmless, and together they show the order. In a company a SIEM does this for all computers.

- On **analyst**, take that night and the early morning from all the tables, and sort them by time. `-t :` cuts each line at the colons, and `-k 2` sorts from the second part, after the file's name: `grep 2026-12-28T0 windows/*.csv | sort -t : -k 2`
