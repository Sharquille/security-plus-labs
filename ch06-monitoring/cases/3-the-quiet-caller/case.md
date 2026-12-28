# Nine gigabytes

sections: 6.2, 6.5
objectives: 2.4 Malicious activity; 4.4 NetFlow; 4.9 Network logs
new exam: 2.5, 4.4, 4.8

## Complaint

"The virus scanner says that all computers are clean. To be sure, I looked at who sends the most. That is 10.6.0.52, with 9 GB, so I took that one away from its owner. Now everything is fine."

## Your job

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Look at last night's connections, `flows.csv`: who called whom, when, and how much was sent. `less` opens a file: the arrow keys move, and `q` leaves: `less flows.csv`
3. One computer is still infected. Find the one that behaves like a program, and not like a person. First count how often each pair talks. `cut -d , -f 2,3` keeps columns 2 and 3, who called and whom. `sort` and `uniq -c` count the pairs, `sort -rn` puts the most first, and `head -5` shows five: `cut -d , -f 2,3 flows.csv | sort | uniq -c | sort -rn | head -5`
4. Several pairs talk often. Now look at the **times** of each. `grep` finds the lines of one pair, with the two addresses in place of FROM and TO, and a comma between them. `head -12` shows the first twelve: `grep FROM,TO flows.csv | head -12`
5. Type `exit`, so you are back on your own computer. Then give the address of the infected computer, in place of ADDRESS: `./lab.sh check ADDRESS`

## Hints

1. Task 3: The biggest sender is only the nightly backup. The one you look for sends very little. See for yourself: `grep 10.6.0.52 flows.csv`
2. Task 4: Look at the minutes and seconds. For one pair, the difference is always 5 minutes, give or take a second. For the others, it jumps.
3. Task 5: It is the first of the two addresses in each line. That one starts the talking.

## Afterwards

A program on that computer calls its owner every five minutes and asks "anything for me to do?" This is **beaconing**, and the address outside is the **command and control** server (C2).

It sends almost nothing, so a list of top senders never shows it. The rhythm gives it away. The virus scanner didn't know the program yet.

**In a real job:** take the computer off the network, but leave it on. Block the address outside. Then search the same list for **other** computers that call it too.

**On the exam:** steady small calls to one unknown address point to C2. A lot of data going to an unknown address points to **exfiltration**. Lists of who talked to whom, without the content, come from NetFlow.

## Ways

### Count, then look at the times

When you see a log like this for the first time.

- On **sensor**, count how often each pair talks: `cut -d , -f 2,3 flows.csv | sort | uniq -c | sort -rn | head -5`
- Look at the times of each pair, with the two addresses in place of FROM and TO: `grep FROM,TO flows.csv | head -12`

### Let the computer measure the rhythm

For a real network, with thousands of pairs. A program that calls home has the same time between its calls. People don't.

- On **sensor**, count for each pair how often the same time came between two calls. The top line is the clock: `awk -F '[:,]' 'NR > 1 { pair = $4 " to " $5; now = $1 * 3600 + $2 * 60 + $3; if (pair in last) count[pair ", every " int((now - last[pair] + 5) / 10) * 10 " seconds"]++; last[pair] = now } END { for (one in count) print count[one], one }' flows.csv | sort -rn | head -3`
