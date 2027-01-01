# Run it twice

sections: 11.3, 4.6
objectives: 4.7 User provisioning; 4.7 Use cases of automation and scripting
new exam: 4.5, 4.6

## Complaint

"My script makes accounts for our new people on all three servers. Last night the network failed in the middle. Now it stops at the first name, every time. I'll delete everybody and start again."

## Your job

Some of those people already work with their accounts, so nothing may be deleted.

1. Go to the administrator's computer, in this window. The line will then start with `admin:~#`: `./lab.sh shell admin`
2. Run the script, and read what stops it: `./add-people.sh`
3. Read the script, `add-people.sh`, and the list of people, `people.txt`. `cat` shows both, one after the other: `cat add-people.sh people.txt`
4. Open the script with `nano`. You are going to change it, so that you can run it again and again: it adds who is missing, and leaves the others alone: `nano add-people.sh`
5. Change the line that adds a person. `id` asks if the account exists, and `||` means "only if that failed, do this". So put `id $person` and `||` in front of `adduser`. All of that goes between quotation marks after `ssh $server`, because it must run on the server. `>/dev/null 2>&1` after `id` keeps it quiet. Ctrl+O and Enter saves, and Ctrl+X leaves: `ssh $server "id $person >/dev/null 2>&1 || adduser -D $person"`
6. Run it **twice**. Both times it must end with "Done": `./add-people.sh`
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: `set -e` at the top means "stop at the first problem". Ana already exists on `web1`, and that counts as a problem. So nobody after her gets an account.
2. Task 5: Taking `set -e` away would also stop the message, but then you wouldn't see **real** problems either.
3. Task 6: If it stops at the same name, your change isn't saved, or the quotation marks aren't right.

## Afterwards

A script that you can safely run twice describes the **result** ("these people exist"), not the steps ("add these people"). Engineers call that idempotent. When something fails halfway, you just run it again.

**In a real job:** the network always fails in the middle one day. Before you trust a script, run it twice, and stop it once halfway, on a machine that doesn't matter.

**On the exam:** making accounts automatically is **user provisioning**. It saves time and treats everyone the same. The same script should also take accounts **away**, on somebody's last day.

## Ways

### Ask first, then add

When you want to understand the script.

- On **admin**, open it: `nano add-people.sh`
- The new line: `ssh $server "id $person >/dev/null 2>&1 || adduser -D $person"`
- Run it twice: `./add-people.sh`

### Without an editor

When you change the same script in several places.

- On **admin**, put the question in front of the command: `sed -i 's/"adduser/"id $person >\/dev\/null 2>\&1 || adduser/' add-people.sh`
- Look at it: `cat add-people.sh`
- Run it twice: `./add-people.sh && ./add-people.sh`

### One connection per server

For a thousand people. The script now connects once for every person on every server. With this line, it connects once per server.

- On **admin**, open it: `nano add-people.sh`
- Take out the line with `for person` and its `done`, and put this in place of the line between them: `ssh $server "for person in $(echo $(cat people.txt)); do id \$person >/dev/null 2>&1 || adduser -D \$person; done"`
- Run it twice: `./add-people.sh`
