# The slow computer

sections: 2.3
objectives: 2.4 Resource consumption; 2.4 Malware attacks
new exam: 2.5

## Complaint

"My computer has been slow since Friday. I closed every window and restarted the browser. A friend ended a strange program for me, but a minute later it was slow again. Is the computer just old?"

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Find the program that keeps the processor busy. The busiest is at the top. Write down the number in front of it (PID), and press `q` to leave: `top`
3. Find what starts that program again. Your colleague's friend ended it too, but it came back. On Linux, **cron** starts programs at fixed times, and `crontab` shows its list with `-l`. One line there starts this program: `crontab -l`
4. Delete that line from cron's list. Leave the others, because the shop's nightly backup must still run. `crontab` opens its list with `-e`, and `EDITOR=nano` in front of it opens it in nano. There, go to the line with the arrow keys. Ctrl+K deletes it, Ctrl+O and Enter saves, and Ctrl+X leaves: `EDITOR=nano crontab -e`
5. End the program now. `kill` does it, with its number from task 2 in place of NUMBER. If the number is gone, look in `top` again: `kill NUMBER`
6. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: Look at the COMMAND column of the first lines. Real system programs live in `/usr/bin`, `/usr/sbin` or `/bin`. Which one lives in a folder for temporary files, with a name that starts with a dot?
2. Task 3: Five stars at the start of a line mean "every minute". Which program does that line start?
3. Task 4: It is the line with `font-cache`. Keep the line with `backup.sh`.
4. Task 5: You're done when it stays away for more than a minute. If it comes back, the line is still in cron's list. Go back to task 4.

## Afterwards

The program had a harmless-sounding name, a hidden folder, and a way to come back. Ending it wasn't enough: the friend did that too. What brings malware back is called **persistence**, and it is what you look for first.

This one only counted, but it behaved like a coin miner: it uses your processor and stays quiet.

You didn't have to delete the file. In a company you would keep it, because somebody has to find out how it got there and which other computers have it.

**In a real job:** take the computer off the network, tell the security team, and usually install it again from a clean image. Cleaning by hand always leaves a doubt.

**On the exam:** slow computers and work that nobody started point to **cryptojacking**. A program that hides inside something useful is a Trojan. One that spreads by itself is a worm.

## Ways

### Look, then repair

When you don't know yet what is wrong. Every step shows you something.

- On **pc**, see what is busy, and note its number: `top`
- See what cron starts: `crontab -l`
- Delete the line with `font-cache`: `EDITOR=nano crontab -e`
- End the program, with its number in place of NUMBER: `kill NUMBER`

### Without an editor

When you know which line has to go, or when ten computers have the same problem.

- On **pc**, first look at what would stay in the list: `crontab -l | grep -v font-cache`
- If that is right, make it the new list: `crontab -l | grep -v font-cache | crontab -`
- End the program by its name: `pkill -f font-cache`

### Search all settings for the program

When your own list looks fine. Every user has a list, and cron isn't the only place that can start something.

- On **pc**, find every file in `/etc` that names the program: `grep -r fontd /etc`
- The file's name says whose list it is. Take the line out of that list: `crontab -u root -l | grep -v fontd | crontab -u root -`
- End the program: `pkill -f font-cache`
