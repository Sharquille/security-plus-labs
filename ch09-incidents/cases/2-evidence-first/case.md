# The program on port 4444

sections: 9.3, 9.1
objectives: 4.8 Chain of custody; 4.8 Acquisition; 4.8 Preservation; 4.8 Containment
new exam: 4.7, 4.8

## Complaint

"There's a strange program on the server. It listens on port 4444, and nobody knows it. I was about to end it and restart the server. The police want to see it later, but we can copy the file afterwards, can't we?"

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. Find the program's number (PID), but don't end it yet. The number is in the last column: `netstat -tlnp`
3. See which file it is, with the number in place of PID: `ls -l /proc/PID/exe`
4. Save a copy of the program with `cp`. Then send it to the analyst's computer with `scp`, into the folder `evidence`.
5. Go to the analyst's computer: `ssh analyst`
6. Write a file `evidence/custody.txt` there, with who collected it, when, and its SHA-256 fingerprint. `sha256sum` makes the fingerprint, and `nano` opens the file.
7. Type `exit` once, so you are back on the server. Only now end the program, with `kill`.
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

If you end the program too early, start the case again.

If you end the program too early, start the case again.

## Hints

1. `(deleted)` means that the program removed its own file from the disk. It now exists **only while it runs**. End it, and the evidence is gone.
2. Linux still lets you copy it, through the running program. Use your number in place of PID: `cp /proc/PID/exe /root/program.bin`
3. Make its fingerprint, then send it: `sha256sum program.bin` and `scp program.bin analyst:evidence/`
4. On the analyst's computer, write the fingerprint, the date and your name into the file. This makes the first line, and `nano` lets you add the rest. Ctrl+O and Enter saves, and Ctrl+X leaves: `sha256sum evidence/program.bin > evidence/custody.txt; date >> evidence/custody.txt; nano evidence/custody.txt`
5. Compare it with the fingerprint from the server. If they are the same, type `exit`, and end the program there: `kill PID`

## Afterwards

Some evidence lives for a year, some only until the next restart. Collect first what disappears first: memory and running programs, then the disk, then the logs that are stored elsewhere anyway. That is the **order of volatility**.

The fingerprint proves that the file the police get is the one you copied. The list says who had it, and when, so everybody knows who could have touched it. Without both, a lawyer can have it thrown out.

**In a real job:** containing the attack and saving the evidence pull in different directions. Often the answer is to take the machine off the network, but leave it **on**.

**On the exam:** "who held the drive between Tuesday and Thursday?" is the **chain of custody**. Work on a copy, never on the original. A notice from a lawyer to keep everything is a **legal hold**.
