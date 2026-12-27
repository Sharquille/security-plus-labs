# The slow computer

sections: 2.3
objectives: 2.4 Resource consumption; 2.4 Trojan
new exam: 2.5

## Complaint

"My computer has been slow since Friday. I closed every window and restarted the browser. A friend ended a strange program for me, but a minute later it was slow again. Is the computer just old?"

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Find the program that keeps the processor busy, and where its file is. Busiest programs first, and `q` leaves: `top`
3. Find out what starts it again. Stop that first, then end the program. The shop's nightly backup must still run.
4. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. In `top`, look at the COMMAND column of the first lines. Real system programs live in `/usr/bin`, `/usr/sbin` or `/bin`. Which one lives in a folder for temporary files, with a name that starts with a dot?
2. Something starts it again every minute. On Linux, `cron` starts programs at fixed times. Show its list: `crontab -l`
3. Open the list, delete the line with `font-cache`, and keep the line with `backup.sh`. In nano, Ctrl+K deletes a line, Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/crontabs/root`
4. Then end the program: `pkill -f font-cache`

## Afterwards

The program had a harmless-sounding name, a hidden folder, and a way to come back. Ending it wasn't enough: the friend did that too. What brings malware back is called **persistence**, and it is what you look for first.

This one only counted, but it behaved like a coin miner: it uses your processor and stays quiet.

You didn't have to delete the file. In a company you would keep it, because somebody has to find out how it got there and which other computers have it.

**In a real job:** take the computer off the network, tell the security team, and usually install it again from a clean image. Cleaning by hand always leaves a doubt.

**On the exam:** slow computers and work that nobody started point to **cryptojacking**. A program that hides inside something useful is a Trojan. One that spreads by itself is a worm.
