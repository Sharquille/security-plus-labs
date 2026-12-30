# Forty findings, one evening

sections: 7.1
objectives: 4.3 Prioritize; 4.3 Common Vulnerability Scoring System (CVSS); 4.3 Exposure factor
new exam: 2.1, 4.3

## Complaint

"The scan found forty weaknesses. We can repair one tonight. The report gives points from 0 to 10, so we take the one with the most points. Agreed?"

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. Read the company's rule for what goes first. It is in `rule.txt`, and `cat` shows it: `cat rule.txt`
3. Read the findings, `findings.csv`. `less` opens a file: the arrow keys move, and `q` leaves: `less findings.csv`
4. Keep only the findings that attackers use now **and** that the internet can reach. Such a line ends with `,yes,internet`. `grep` finds it, and a `$` at the end of what you look for means "the line ends here". Put it between quotation marks: `grep ',yes,internet$' findings.csv`
5. Put those in order of points, highest first. Take the same `grep`, and send what it finds to `sort` with a `|`. `-t ,` says that a comma separates the columns, `-k 4` that column 4 has the points, and `-rn` that the highest number comes first: `grep ',yes,internet$' findings.csv | sort -t , -k 4 -rn`
6. Which finding goes first? It is the first line of the list that you just made. Type `exit`, so you are back on your own computer. Then give its number, such as LAB-123, in place of NUMBER: `./lab.sh check NUMBER`

## Hints

1. Task 4: Is one of these used by attackers now, and can the internet reach it? They have the most points of all: `sort -t , -k 4 -rn findings.csv | head -3`
2. Task 6: It isn't the one with the most points of all. That one can wait, because nobody uses it or can reach it.

## Afterwards

The finding with the most points sat on a test machine that nobody outside can reach. The one that you chose has fewer points, but attackers use it today, and it faces the internet.

Points say how bad a weakness **can** be. They don't know your network, and they don't know what is being attacked this week.

**In a real job:** three questions come before the points: is it used in attacks now, can they reach it, and what do we lose? CISA, the cyber security agency of the United States, publishes a free list of weaknesses that are used in real attacks.

**On the exam:** **CVE** is the name of one weakness. **CVSS** is its score from 0 to 10. A finding that turns out to be nothing is a **false positive**; a weakness that the scan missed is a false negative, and that is the worse one.

## Ways

### Filter, then sort

When you want to see the other urgent ones too.

- On **scanner**, keep what attackers use now and the internet can reach, with the most points first: `grep ',yes,internet$' findings.csv | sort -t , -k 4 -rn`

### Look at the columns

In a script. It gives only the answer, and a word in another column can't fool it.

- On **scanner**, column 4 has the points, 5 says if it is used, and 6 who can reach it: `awk -F , '$5 == "yes" && $6 == "internet" && $4 > most { most = $4; first = $1 } END { print first }' findings.csv`

### Put the whole list in order

When you plan the month, and not only this evening.

- On **scanner**, give the urgent ones a 1 and the rest a 2, and sort by that and by points: `awk -F , 'NR > 1 { print ($5 == "yes" && $6 == "internet" ? 1 : 2) "," $0 }' findings.csv | sort -t , -k 1,1n -k 5,5rn | head`
