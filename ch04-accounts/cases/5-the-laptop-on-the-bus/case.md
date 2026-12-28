# The laptop on the bus

sections: 4.2
objectives: 4.6 Multifactor authentication; 4.6 Something you know; 4.6 Something you have
new exam: 4.5

## Complaint

"Ana signs in with her key now, so nobody can guess a password any more. But yesterday she left her laptop on the bus, and the key is on it. She got it back. Next time, the finder must not get in. Shall we give her a second key, to be sure?"

## Your job

Ana's password is still `tea-and-cake-42`. It isn't written down on the laptop.

1. Go to Ana's laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Do what the finder would do: sign in on `server` as Ana, with her key `keys/ana`. See how far you get. `exit` brings you back.
3. Think first: who has the second key, if the laptop is on the bus again? Choose a second proof that the finder doesn't have.
4. Go to the server as administrator: `ssh server`
5. Make it ask for both proofs when Ana signs in. Nothing changes for the others. Put the rule in a file of its own. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/ssh/sshd_config.d/ana.conf`
6. Check it for mistakes, then let the server read it: `sshd -t && pkill -HUP -o sshd`
7. Type `exit` once, so you are back on the laptop, and sign in as Ana again. Now the server must ask for the second proof too.
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: The finder needs only one command: `ssh -i keys/ana ana@server`
2. Task 3: Two keys on one laptop are lost together. Something that Ana **knows** isn't on the bus.
3. Task 5: The first line of your file says for whom the rules are: `Match User ana`
4. Task 5: The second line allows a password again: `PasswordAuthentication yes`
5. Task 5: The third line asks for the key **and then** the password. That is what the comma means: `AuthenticationMethods publickey,password`
6. Task 7: It is the command from task 2. First the key works in silence, and then the server asks for Ana's password.

## Afterwards

The finder of the laptop has the key, but not the password. Somebody who guesses the password doesn't have the key. A thief now needs both, and they are in two different places: one in a bag, one in Ana's head.

Two keys, or two passwords, would be twice the same **kind** of proof. They are often lost together.

**In a real job:** the second proof is usually a code or a question on a phone, or a small hardware key. Start with administrators and with everything that can be reached from the internet. And decide beforehand how people get in when they lose one of the two.

**On the exam:** the kinds are something you **know** (password, PIN), something you **have** (key, phone, token), something you **are** (fingerprint) and somewhere you **are** (location). A password and a PIN together are not multifactor authentication.

## Ways

### With the editor

For one person.

- On **server**, open a new file with settings: `nano /etc/ssh/sshd_config.d/ana.conf`
- The first line: `Match User ana`
- The second line: `PasswordAuthentication yes`
- The third line: `AuthenticationMethods publickey,password`
- Check them, and let the server read them: `sshd -t && pkill -HUP -o sshd`

### See the result before it counts

When a mistake would lock people out. The server tells you what will hold for one person.

- On **server**, write the file: `printf 'Match User ana\nPasswordAuthentication yes\nAuthenticationMethods publickey,password\n' > /etc/ssh/sshd_config.d/ana.conf`
- See what would hold for Ana, and then for Ben: `for name in ana ben; do echo "$name:"; sshd -T -C user=$name,host=laptop,addr=10.4.0.10 | grep -iE '^(passwordauth|authenticationmethods)'; done`
- If that is right, let the server read it: `pkill -HUP -o sshd`

### A rule for the whole team

When everybody in finance needs it. Somebody who joins the team gets the rule too.

- On **server**, write it for the group: `printf 'Match Group finance\nPasswordAuthentication yes\nAuthenticationMethods publickey,password\n' > /etc/ssh/sshd_config.d/finance.conf`
- Check it, and let the server read it: `sshd -t && pkill -HUP -o sshd`
