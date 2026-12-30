# Three servers, one is different

sections: 11.3, 8.1
objectives: 4.7 Enforcing baselines; 4.7 Automation and scripting; 4.1 Secure baselines
new exam: 4.6

## Complaint

"All three web servers have the same settings, I installed them myself in spring. I don't need to check them. And if I did, I'd have to sign in to three machines every day."

## Your job

Let a script do the looking.

1. Go to the administrator's computer, in this window. The line will then start with `admin:~#`: `./lab.sh shell admin`
2. Read the agreed settings, the **baseline**, in `baseline/nginx.conf`. `cat` shows a file: `cat baseline/nginx.conf`
3. Open the script that somebody started, `check.sh`, with `nano`. You are going to finish it. It must show the name of each server whose settings differ from the baseline, and nothing else. It already goes past all three servers, and only the comparing is missing: `nano check.sh`
4. Put the comparing in place of the line that starts with `#`. It needs three things: `ssh $server cat` gets the server's `/etc/nginx/nginx.conf`, `cmp -s` compares that with the baseline (`-` is what came through the `|`), and `|| echo $server` shows the name if they differ. Ctrl+O and Enter saves, and Ctrl+X leaves: `ssh $server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || echo $server`
5. Run it: `./check.sh`
6. Repair the server that it names. Send it the baseline with `scp`, as its `/etc/nginx/nginx.conf`. First comes the file, then the server, in place of NAME, a colon and the place: `scp baseline/nginx.conf NAME:/etc/nginx/nginx.conf`
7. Let its web server load that. `ssh` runs the command that comes after the server's name, in place of NAME. The command is `nginx -s reload`: `ssh NAME nginx -s reload`
8. Run your script once more. If it shows nothing, everything is as agreed: `./check.sh`
9. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: In each round, `$server` is the name of one server. `cmp -s` compares silently, and `||` means "if not, then".
2. Task 8: If it still names a server, that one doesn't have the baseline yet. Send it again.

## Afterwards

Somebody had changed one server by hand, months ago, "only for a test". Servers slowly drift away from what was agreed, and nobody sees it, because everything still works.

Your script takes a second, never gets tired, and can run every night. The lab tried it with another server too: it found that one as well.

**In a real job:** tools such as Ansible do this for thousands of machines, and also repair them. Start with a script that only **reports**. One that repairs by itself can also break everything by itself.

**On the exam:** this is **enforcing a baseline**. The dangers of automation are in the notes too: a single point of failure, cost, and technical debt, such as a script that nobody understands any more.

## Ways

### Repair the one it names

When one server is different.

- On **admin**, open the script: `nano check.sh`
- Its new line: `ssh $server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || echo $server`
- Run it: `./check.sh`
- Send the baseline, with the server's name in place of NAME: `scp baseline/nginx.conf NAME:/etc/nginx/nginx.conf`
- Load it there: `ssh NAME nginx -s reload`

### See what is different, then repair all

When you have many servers. Somebody may have had a good reason for the change, so look at it before you overwrite it.

- On **admin**, open the script: `nano check.sh`
- Its new line: `ssh $server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || echo $server`
- See the difference on every server that it names: `for server in $(./check.sh); do echo "$server:"; ssh $server cat /etc/nginx/nginx.conf | diff baseline/nginx.conf -; done`
- Repair every server that it names: `for server in $(./check.sh); do scp baseline/nginx.conf $server:/etc/nginx/nginx.conf && ssh $server nginx -s reload; done`

### Compare fingerprints

When the files are large or the line is slow. Only a short fingerprint goes over the network.

- On **admin**, open the script: `nano check.sh`
- Its new line: `[ "$(ssh $server 'sha256sum < /etc/nginx/nginx.conf')" = "$(sha256sum < baseline/nginx.conf)" ] || echo $server`
- Repair every server that it names: `for server in $(./check.sh); do scp baseline/nginx.conf $server:/etc/nginx/nginx.conf && ssh $server nginx -s reload; done`
