# Ten thousand guesses

sections: 4.2, 4.5, 4.8
objectives: 4.6 Multifactor authentication; 4.6 Password concepts; 4.1 Hardening targets
new exam: 4.1, 4.5

## Complaint

"Our server is on the internet, and somebody guesses passwords all day long: ten thousand yesterday. Ana's password is `tea-and-cake-42`. She says that's long enough. Can we make the guessing pointless, without locking Ana out?"

## Your job

1. Go to Ana's laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Give the server the **public** half of Ana's key pair, `keys/ana.pub`. `ssh-copy-id` does it, with the key after `-i`, and then `ana@server`. It asks for Ana's password one last time. The screen stays empty while you type it. You can ignore the lines with `expr`: `ssh-copy-id -i keys/ana.pub ana@server`
3. Make sure that Ana now gets in without a password. Sign in with `ssh`, as `ana@server`. `-i` says which key to use, here her private half, `keys/ana`. `exit` brings you back: `ssh -i keys/ana ana@server`
4. Go to the machine `server` with `ssh`, as administrator. Stay signed in there until you know that the later tasks work: `ssh server`
5. See which ways to sign in the server allows. The program that lets people in is `sshd`, and with `-T` it shows all its settings. Send them to `grep`, and look for `password` and `interactive`. `-i` ignores capitals, and `-E` lets you look for two words, with a `|` between them, all between quotation marks: `sshd -T | grep -i -E 'password|interactive'`
6. Make the server refuse passwords from everybody. That goes in a file of its own, `/etc/ssh/sshd_config.d/keys-only.conf`, which you open with `nano`. It needs two lines, because there are two ways to ask for a password. The first: `PasswordAuthentication no`. The second: `KbdInteractiveAuthentication no`. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/ssh/sshd_config.d/keys-only.conf`
7. Check your settings, and let the server read them. `sshd -t` looks for mistakes. `pkill -HUP` sends a program the message to read its settings again, and `-o` picks the oldest `sshd`, so your own session stays. `&&` between the two means "only if that went well": `sshd -t && pkill -HUP -o sshd`
8. Open a **second** Terminal window, and go to Ana's laptop there: `./lab.sh shell laptop`
9. See if Ana can still sign in with her key, as in task 3. If not, repair it in the first window: `ssh -i keys/ana ana@server`
10. Type `exit` in both windows, until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 5: There are two ways to ask for a password: `passwordauthentication` and `kbdinteractiveauthentication`. Both must become `no`.
2. Task 9: The first window, where you are still signed in, is your way back if you made a mistake. That is how you avoid locking yourself out.

## Afterwards

The guesses still arrive, but there is nothing left to guess. The key's private half never leaves Ana's laptop, so the server can't lose it either.

You did it in the safe order: first the new way in, then a test, and only then close the old way.

**In a real job:** the next question is "what if the laptop is stolen?" Protect the key with a passphrase, or keep it on a small hardware key.

**On the exam:** a key is **something you have**, a password is something you know. Together they are two factors. One of them alone is still one. The server keeps the public key, never the private one. Locking an account after some wrong guesses also slows guessing down, but it lets an attacker lock out real people.

## Ways

### Ana brings her own key

When the person is there, and types the password. You never need to know it.

- On **laptop**, put the public key on the server: `ssh-copy-id -i keys/ana.pub ana@server`
- On **server**, open a new file with settings: `nano /etc/ssh/sshd_config.d/keys-only.conf`
- The first line: `PasswordAuthentication no`
- The second line: `KbdInteractiveAuthentication no`
- Check them, and let the server read them: `sshd -t && pkill -HUP -o sshd`

### The administrator does everything

When you prepare many accounts. You need nobody's password, only their public key.

- On **laptop**, put Ana's public key in her account: `ssh server 'mkdir -p -m 700 /home/ana/.ssh && cat >> /home/ana/.ssh/authorized_keys && chown -R ana:ana /home/ana/.ssh' < keys/ana.pub`
- First see that the key works: `ssh -i keys/ana -o BatchMode=yes ana@server true && echo "It works"`
- Then refuse passwords: `ssh server "printf 'PasswordAuthentication no\nKbdInteractiveAuthentication no\n' > /etc/ssh/sshd_config.d/keys-only.conf && sshd -t && pkill -HUP -o sshd"`

### Say what is needed, not what is forbidden

One line in place of two. It also refuses any other way in that you didn't think of.

- On **laptop**, put Ana's public key in her account: `ssh server 'mkdir -p -m 700 /home/ana/.ssh && cat >> /home/ana/.ssh/authorized_keys && chown -R ana:ana /home/ana/.ssh' < keys/ana.pub`
- First see that the key works: `ssh -i keys/ana -o BatchMode=yes ana@server true && echo "It works"`
- Then ask everybody for a key: `ssh server "echo 'AuthenticationMethods publickey' > /etc/ssh/sshd_config.d/keys-only.conf && sshd -t && pkill -HUP -o sshd"`
