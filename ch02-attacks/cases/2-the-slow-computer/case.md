# The slow computer

sections: 2.3
objectives: 2.4 Resource consumption; 2.4 Trojan
new exam: 2.5

## Complaint

"My computer has been slow since Friday. I closed every window and restarted the browser. A friend ended a strange program for me, but a minute later it was slow again. Is the computer just old?"

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Find the program that keeps the processor busy. The busiest is at the top. Write down the number in front of it (PID), and press `q` to leave: `top`
3. The friend ended this program too, but it came back. So something starts it again. On Linux, **cron** starts programs at fixed times. Find the line in its list that starts this program: `crontab -l`
4. Delete that line, and leave the others, because the shop's nightly backup must still run. In nano, go to the line with the arrow keys. Ctrl+K deletes it, Ctrl+O and Enter saves, and Ctrl+X leaves: `EDITOR=nano crontab -e`
5. Now end the program, with its number from task 2 in place of NUMBER. If the number is gone, look in `top` again: `kill NUMBER`
6. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. In `top`, look at the COMMAND column of the first lines. Real system programs live in `/usr/bin`, `/usr/sbin` or `/bin`. Which one lives in a folder for temporary files, with a name that starts with a dot?
2. In cron's list, five stars at the start of a line mean "every minute". Which program does that line start?
3. It is the line with `font-cache`. Keep the line with `backup.sh`: `EDITOR=nano crontab -e`
4. Then end the program by its name: `pkill -f font-cache`

## Afterwards

The program had a harmless-sounding name, a hidden folder, and a way to come back. Ending it wasn't enough: the friend did that too. What brings malware back is called **persistence**, and it is what you look for first.

This one only counted, but it behaved like a coin miner: it uses your processor and stays quiet.

You didn't have to delete the file. In a company you would keep it, because somebody has to find out how it got there and which other computers have it.

**In a real job:** take the computer off the network, tell the security team, and usually install it again from a clean image. Cleaning by hand always leaves a doubt.

**On the exam:** slow computers and work that nobody started point to **cryptojacking**. A program that hides inside something useful is a Trojan. One that spreads by itself is a worm.
