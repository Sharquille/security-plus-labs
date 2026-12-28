# The lucky guess

sections: 6.6
objectives: 2.4 Password attacks; 2.4 Spraying; 4.9 Application logs
new exam: 2.5, 4.8

## Complaint

"Monday morning. Ben is angry, because he typed his password wrong eleven times. That must be the attack that the alarm shows. Everybody else had one mistake at most, so nobody else is in danger."

## Your job

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Look at last night's sign-ins. The arrow keys move, and `q` leaves: `less signin.log`
3. Find the address that really attacked, and the one account it got into. `grep`, `sort` and `uniq -c` can count the lines for you.
4. Type `exit`, so you are back on your own computer. Then give the name of that account, in place of NAME: `./lab.sh check NAME`

## Hints

1. Task 3: Don't count mistakes per person. Count them per **address**, the last word of each line.
2. Task 3: This counts them: `grep failed signin.log | awk '{ print $NF }' | sort | uniq -c`
3. Task 3: One address failed with many different names, once each. See its lines, with the address in place of ADDRESS: `grep ADDRESS signin.log`
4. Task 3: Among those lines is one that says `accepted`: `grep ADDRESS signin.log | grep accepted`

## Afterwards

The attacker tried **one** common password on every account, once. Nobody was locked out, and nobody noticed. Each person had one harmless-looking mistake. Only the view per address showed the pattern.

Ben just had a bad morning: one person, one address inside the office, and then the right password.

**In a real job:** the account is now in the attacker's hands. End its open sessions, set a new password, look at what it did since then, and turn on a second factor.

**On the exam:** one password on many accounts is **password spraying**. Many passwords on one account is **brute force**, and a lock-out stops that one but not the other. Trying stolen name and password pairs from another site is credential stuffing.

## Ways

### Count per address

When you don't know yet what you are looking for.

- On **sensor**, count the mistakes of every address: `grep failed signin.log | awk '{ print $NF }' | sort | uniq -c`
- See when that address did get in, with the address in place of ADDRESS: `grep ADDRESS signin.log | grep accepted`

### Only from outside

The fastest one, when nobody may sign in from outside. It misses an attacker who is already inside.

- On **sensor**, show every sign-in that worked, but not from the company's own addresses: `grep accepted signin.log | grep -v 'from 10\.'`

### One question for the whole log

For a log with a million lines, or every night in a script. It looks for the pattern itself: one address that tried different names, and then got in.

- On **sensor**, count the different names of each address: `awk '$3 == "failed" && !seen[$8, $6]++ { names[$8]++ } $3 == "accepted" && names[$8] > 2 { print $6, "from", $8 }' signin.log`
