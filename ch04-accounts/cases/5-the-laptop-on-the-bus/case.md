# The laptop on the bus

sections: 4.2
objectives: 4.6 Multifactor authentication; 4.6 Something you know; 4.6 Something you have
new exam: 4.5

## Complaint

"Ana signs in with her key now, so nobody can guess a password any more. But yesterday she left her laptop on the bus, and the key is on it. She got it back. Next time, the finder must not get in. Shall we give her a second key, to be sure?"

## Your job

Ana's password is still `tea-and-cake-42`. It isn't written down on the laptop.

1. Go to Ana's laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Do what the finder would do, and see how far you get. `exit` brings you back: `ssh -i keys/ana ana@server`
3. Think first: who has the second key, if the laptop is on the bus again? Choose a second proof that the finder doesn't have.
4. Go to the server as administrator, and make it ask for both proofs when Ana signs in. Nothing changes for the others: `ssh server`
5. Type `exit` once, so you are back on the laptop. Sign in as Ana with both proofs: `ssh -i keys/ana ana@server`
6. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Two keys on one laptop are lost together. Something that Ana **knows** isn't on the bus.
2. The program that lets people in is `sshd`. On the server, put the new rule in a file of its own. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/ssh/sshd_config.d/ana.conf`
3. The first line says for whom the rules are: `Match User ana`
4. The next two lines allow a password again, but only after the key. The comma means "and then": `PasswordAuthentication yes` and `AuthenticationMethods publickey,password`
5. Check for mistakes, then let the program read its settings again: `sshd -t && pkill -HUP -o sshd`

## Afterwards

The finder of the laptop has the key, but not the password. Somebody who guesses the password doesn't have the key. A thief now needs both, and they are in two different places: one in a bag, one in Ana's head.

Two keys, or two passwords, would be twice the same **kind** of proof. They are often lost together.

**In a real job:** the second proof is usually a code or a question on a phone, or a small hardware key. Start with administrators and with everything that can be reached from the internet. And decide beforehand how people get in when they lose one of the two.

**On the exam:** the kinds are something you **know** (password, PIN), something you **have** (key, phone, token), something you **are** (fingerprint) and somewhere you **are** (location). A password and a PIN together are not multifactor authentication.
