# The program on port 4444

sections: 9.3, 9.1
objectives: 4.8 Chain of custody; 4.8 Acquisition; 4.8 Preservation; 4.8 Containment
new exam: 4.7, 4.8

## Complaint

"There's a strange program on the server. It listens on port 4444, and nobody knows it. I was about to end it and restart the server. The police want to see it later, but we can copy the file afterwards, can't we?"

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. Find the program's number (PID), but don't end it yet. It listens on port 4444. `netstat` shows it with `-tlnp`, and the number is in the last column, before the name: `netstat -tlnp`
3. See which file it is. Linux keeps that in `/proc`, in a folder with the program's number, under the name `exe`. `ls -l` shows where it points to. Use your number in place of PID: `ls -l /proc/PID/exe`
4. Save a copy of the program with `cp`, as `/root/program.bin`. Linux still lets you copy that `exe` while it runs. Use your number in place of PID: `cp /proc/PID/exe /root/program.bin`
5. Make the copy's fingerprint with `sha256sum`, so you can compare it later: `sha256sum program.bin`
6. Send the copy to the machine `analyst`, into the folder `evidence`, with `scp`. After the machine's name comes a colon, and then the folder: `scp program.bin analyst:evidence/`
7. Go to the analyst's computer, `analyst`, with `ssh`: `ssh analyst`
8. Write down what it is, when you collected it, and who you are, in `evidence/custody.txt`. Put the fingerprint in it with `sha256sum` and a `>`, add the time with `date` and a `>>`, and open it in `nano` to add your name. Ctrl+O and Enter saves, and Ctrl+X leaves: `sha256sum evidence/program.bin > evidence/custody.txt; date >> evidence/custody.txt; nano evidence/custody.txt`
9. Type `exit` once to go back to the server, and only now end the program. `kill` does it, with its number in place of PID: `kill PID`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

If you end the program too early, start the case again.

## Hints

1. Task 3: `(deleted)` means that the program removed its own file from the disk. It now exists **only while it runs**. End it, and the evidence is gone.
2. Task 8: Compare the fingerprint with the one from task 5. If they are the same, your copy is good.

## Afterwards

Some evidence lives for a year, some only until the next restart. Collect first what disappears first: memory and running programs, then the disk, then the logs that are stored elsewhere anyway. That is the **order of volatility**.

The fingerprint proves that the file the police get is the one you copied. The list says who had it, and when, so everybody knows who could have touched it. Without both, a lawyer can have it thrown out.

**In a real job:** containing the attack and saving the evidence pull in different directions. Often the answer is to take the machine off the network, but leave it **on**.

**On the exam:** "who held the drive between Tuesday and Thursday?" is the **chain of custody**. Work on a copy, never on the original. A notice from a lawyer to keep everything is a **legal hold**.

## Ways

### Copy, compare, end

The way to learn it. You see every step.

- On **server**, find the number of the program: `netstat -tlnp`
- Copy it while it runs, with the number in place of PID: `cp /proc/PID/exe /root/program.bin`
- Make its fingerprint: `sha256sum program.bin`
- Send it: `scp program.bin analyst:evidence/`
- On **analyst**, write down the fingerprint and the time, and add your name: `sha256sum evidence/program.bin > evidence/custody.txt; date >> evidence/custody.txt; nano evidence/custody.txt`
- On **server**, end it: `kill PID`

### Write nothing on the server

Better in a real case. The server's disk is evidence too, and every new file can overwrite something that was deleted.

- On **server**, send the program straight to the analyst, without a copy here: `ssh analyst 'cat > evidence/program.bin' < /proc/$(pgrep updater)/exe`
- Make its fingerprint on this side: `sha256sum < /proc/$(pgrep updater)/exe`
- Make it on the other side too, and write down when and who, with your name in place of YOURNAME: `ssh analyst 'cd evidence && sha256sum program.bin > custody.txt && echo "Collected by YOURNAME, $(date)" >> custody.txt && cat custody.txt'`
- If both fingerprints are the same, end the program: `pkill updater`
