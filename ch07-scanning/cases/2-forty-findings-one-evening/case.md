# Forty findings, one evening

sections: 7.1
objectives: 4.3 Prioritize; 4.3 Common Vulnerability Scoring System (CVSS); 4.3 Exposure factor
new exam: 2.1, 4.3

## Complaint

"The scan found forty weaknesses. We can repair one tonight. The report gives points from 0 to 10, so we take the one with the most points. Agreed?"

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. The company has a rule for what goes first. Read it: `cat rule.txt`
3. Then read the findings. The arrow keys move, and `q` leaves: `less findings.csv`
4. Which finding goes first, by that rule? `grep` and `sort` can do the work. Type `exit`, so you are back on your own computer. Then give its number, such as LAB-123, in place of NUMBER: `./lab.sh check NUMBER`

## Hints

1. Task 4: Is one of these used by attackers now, and can the internet reach it? They have the most points of all: `sort -t , -k 4 -rn findings.csv | head -3`
2. Task 4: Keep only the findings that attackers use now **and** that the internet can reach: `grep ',yes,internet$' findings.csv`
3. Task 4: Put those in order of points, highest first. The first line is your answer: `grep ',yes,internet$' findings.csv | sort -t , -k 4 -rn`

## Afterwards

The finding with the most points sat on a test machine that nobody outside can reach. The one that you chose has fewer points, but attackers use it today, and it faces the internet.

Points say how bad a weakness **can** be. They don't know your network, and they don't know what is being attacked this week.

**In a real job:** three questions come before the points: is it used in attacks now, can they reach it, and what do we lose? CISA, the cyber security agency of the United States, publishes a free list of weaknesses that are used in real attacks.

**On the exam:** **CVE** is the name of one weakness. **CVSS** is its score from 0 to 10. A finding that turns out to be nothing is a **false positive**; a weakness that the scan missed is a false negative, and that is the worse one.
