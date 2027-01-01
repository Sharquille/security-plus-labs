# Which came first?

sections: 9.2, 9.1
objectives: 4.9 Application logs; 4.9 Firewall logs; 4.8 Analysis
new exam: 4.8

## Complaint

"Somebody stole our customer list. The sign-in log says that the thief signed in on **26** December. The web server was only attacked on the **27th**, hours later. So the web server isn't how they got in, and we can leave it alone. Right?"

## Your job

1. Go to the analyst's computer, in this window. The line will then start with `analyst:~#`: `./lab.sh shell analyst`
2. Look at the start of all three logs, and at how each one writes the time. Each machine kept its own, in the folder `logs`. `head -n 4` shows the first four lines, and `*` means every file in the folder: `head -n 4 logs/*`
3. Find the attack on the web server, and the address it came from. The attacker sent a file to `/upload`. `grep` finds that line in `logs/web.log`, if you look for `upload`: `grep upload logs/web.log`
4. Look for that address in all three logs. `grep` does it, with the address in place of ADDRESS. Then put the steps in the right order: `grep ADDRESS logs/*`
5. How many minutes after that attack did the thief sign in? Type `exit`, so you are back on your own computer. Then give the number, in place of MINUTES: `./lab.sh check MINUTES`

## Hints

1. Task 5: Look at the end of each time. `+0000` and `Z` both mean world time, UTC. `-0500` is New York in winter: five hours **behind** UTC.
2. Task 5: So add five hours to the times in `signin.log`. 21:30 on the 26th in New York is 02:30 on the 27th in UTC.
3. Task 5: Now both times are in UTC. Subtract the attack from the sign-in.

## Afterwards

The order was the other way round. First the web server, then the sign-in, then the data left. The web server **was** the way in, and leaving it alone would have left the door open.

Nobody lied, and no log was wrong. The clocks used different time zones, and that turned the story around.

**In a real job:** put all logs in one time zone first, always UTC, and only then tell the story. Computers get their time from one source (NTP), and send their logs to one place, so that a thief can't change them on the machine itself.

**On the exam:** logs that disagree by a whole number of hours point to time zones. A SIEM puts them in one form, which is called **normalization**. The steps are preparation (long before the alert), detection, analysis, containment, eradication, recovery and lessons learned.

## Ways

### By hand

For one thief and three logs.

- On **analyst**, find the attack and the address: `grep upload logs/web.log`
- Find that address everywhere, with the address in place of ADDRESS: `grep ADDRESS logs/*`
- Add five hours to the time in `signin.log`, and subtract.

### Let `date` do the sum

When there are many times, or when midnight is in between, as it is here. That is where people make mistakes.

- On **analyst**, get the times of the attack and of the sign-in: `for ip in $(grep upload logs/web.log | cut -d ' ' -f 1); do grep "$ip" logs/*; done`
- Turn both into seconds, with the time of the attack in place of START, and the time from `signin.log` in place of END: `echo $(( ($(date -u -d "2026-12-26 END" +%s) + 5 * 3600 - $(date -u -d "2026-12-27 START" +%s)) / 60 ))`
