# The lucky guess

sections: 6.6
objectives: 2.4 Password attacks; 2.4 Spraying; 4.9 Application logs
new exam: 2.5, 4.8

## Complaint

"Monday morning. Ben is angry, because he typed his password wrong eleven times. That must be the attack that the alert shows. Everybody else had one mistake at most, so nobody else is in danger."

## Your job

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Look at last night's sign-ins, `signin.log`. `less` opens a file: the arrow keys move, and `q` leaves: `less signin.log`
3. Count the failed sign-ins per **address**, and not per person. That takes four small steps, with a `|` between them. `grep` takes the lines with `failed`, `awk '{ print $NF }'` keeps the last word of each, `sort` puts the same ones together, and `uniq -c` counts them: `grep failed signin.log | awk '{ print $NF }' | sort | uniq -c`
4. Find the address that failed with many different names, once each. `grep` shows all lines of an address in `signin.log`. Try the ones that failed often, in place of ADDRESS: `grep ADDRESS signin.log`
5. Find the account that this address got into. One of its lines says `accepted`. Send the lines to a second `grep`, which looks for that word: `grep ADDRESS signin.log | grep accepted`
6. Type `exit`, so you are back on your own computer. Then give the name of that account, in place of NAME: `./lab.sh check NAME`

## Hints

1. Task 3: The address with the most mistakes isn't always the attacker. Somebody who forgot a password makes many mistakes too, but always with one name.
2. Task 4: Try each address with many mistakes. The attacker's has another name on almost every line.
3. Task 5: The name stands in front of the word `from`.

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
