# Three servers, one is different

sections: 11.3, 8.1
objectives: 4.7 Enforcing baselines; 4.7 Automation and scripting; 4.1 Secure baselines
new exam: 4.6

## Complaint

"All three web servers have the same settings, I installed them myself in spring. I don't need to check them. And if I did, I'd have to sign in to three machines every day."

## Your job

Let a script do the looking.

1. Go to the administrator's computer, in this window. The line will then start with `admin:~#`: `./lab.sh shell admin`
2. Read the agreed settings, the **baseline**: `cat baseline/nginx.conf`
3. Finish the script that somebody started. It must show the name of each server whose `/etc/nginx/nginx.conf` differs from the baseline, and nothing else. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano check.sh`
4. Run it: `./check.sh`
5. Repair the server that it names: give it the baseline, and let its web server load it. You can do both from here, with `scp` and `ssh`.
6. Run your script once more. If it shows nothing, everything is as agreed.
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: The script already goes past all three servers. In each round, `$server` is the name of one. Only the comparing is missing.
2. Task 3: `ssh $server cat FILE` shows a file from that server. `cmp -s` compares two files silently. `||` means "if not, then".
3. Task 3: Put this in place of the line that starts with `#`: `ssh $server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || echo $server`
4. Task 5: Send it the baseline, with the server's name in place of NAME: `scp baseline/nginx.conf NAME:/etc/nginx/nginx.conf`
5. Task 5: Let its web server load that: `ssh NAME nginx -s reload`
6. Task 6: If it still names a server, that one doesn't have the baseline yet. Go back to task 5.

## Afterwards

Somebody had changed one server by hand, months ago, "only for a test". Servers slowly drift away from what was agreed, and nobody sees it, because everything still works.

Your script takes a second, never gets tired, and can run every night. The lab tried it with another server too: it found that one as well.

**In a real job:** tools such as Ansible do this for thousands of machines, and also repair them. Start with a script that only **reports**. One that repairs by itself can also break everything by itself.

**On the exam:** this is **enforcing a baseline**. The dangers of automation are in the notes too: a single point of failure, cost, and technical debt, such as a script that nobody understands any more.
