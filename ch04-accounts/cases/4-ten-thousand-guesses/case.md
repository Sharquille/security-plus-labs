# Ten thousand guesses

sections: 4.2, 4.5, 4.8
objectives: 4.6 Multifactor authentication; 4.6 Password concepts; 4.1 Hardening targets
new exam: 4.1, 4.5

## Complaint

"Our server is on the internet, and somebody guesses passwords all day long: ten thousand yesterday. Ana's password is `tea-and-cake-42`. She says that's long enough. Can we make the guessing pointless, without locking Ana out?"

## Your job

1. Go to Ana's laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Ana already has a key pair in the folder `keys`. Give the server the **public** half, with Ana's password one last time. The screen stays empty while you type it. You can ignore the lines with `expr`: `ssh-copy-id -i keys/ana.pub ana@server`
3. Make sure that the key works. `exit` brings you back: `ssh -i keys/ana ana@server`
4. Go to the server as administrator, and make it refuse passwords from everybody: `ssh server`
5. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. The program that lets people in is `sshd`. See what it allows now: `sshd -T | grep -i -E 'password|interactive'`
2. Put your settings in a file of their own: `nano /etc/ssh/sshd_config.d/keys-only.conf`
3. It needs these two lines, because there are two ways to ask for a password: `PasswordAuthentication no` and `KbdInteractiveAuthentication no`. Ctrl+O and Enter saves, and Ctrl+X leaves.
4. Check for mistakes, then let the program read its settings again: `sshd -t && pkill -HUP -o sshd`
5. Keep the window that you have open until a second sign-in works. That is how you avoid locking yourself out.

## Afterwards

The guesses still arrive, but there is nothing left to guess. The key's private half never leaves Ana's laptop, so the server can't lose it either.

You did it in the safe order: first the new way in, then a test, and only then close the old way.

**In a real job:** the next question is "what if the laptop is stolen?" Protect the key with a passphrase, or keep it on a small hardware key.

**On the exam:** a key is **something you have**, a password is something you know. Together they are two factors. One of them alone is still one. The server keeps the public key, never the private one. Locking an account after some wrong guesses also slows guessing down, but it lets an attacker lock out real people.
