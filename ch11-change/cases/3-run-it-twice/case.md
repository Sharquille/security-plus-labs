# Run it twice

sections: 11.3, 4.6
objectives: 4.7 User provisioning; 4.7 Automation and scripting
new exam: 4.5, 4.6

## Complaint

"My script makes accounts for our new people on all three servers. Last night the network failed in the middle. Now it stops at the first name, every time. I'll delete everybody and start again."

## Your job

Some of those people already work with their accounts, so nothing may be deleted.

1. Go to the administrator's computer, in this window. The line will then start with `admin:~#`: `./lab.sh shell admin`
2. Run the script, and read what stops it: `./add-people.sh`
3. Read the script and the list of people: `cat add-people.sh people.txt`
4. Change the script, so that you can run it again and again: it adds who is missing, and leaves the others alone. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano add-people.sh`
5. Run it **twice**. Both times it must end with "Done".
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: `set -e` at the top means "stop at the first problem". Ana already exists on `web1`, and that counts as a problem. So nobody after her gets an account.
2. Task 4: Taking `set -e` away would hide **real** problems too. Ask first if the account exists. `id NAME` succeeds when it does, and `||` means "only if that failed, do this".
3. Task 4: The line that adds a person becomes: `ssh $server "id $person >/dev/null 2>&1 || adduser -D $person"`
4. Task 5: It is the command from task 2. If it stops at the same name, your change isn't saved, or the quotation marks aren't right.

## Afterwards

A script that you can safely run twice describes the **result** ("these people exist"), not the steps ("add these people"). Engineers call that idempotent. When something fails halfway, you just run it again.

**In a real job:** the network always fails in the middle one day. Before you trust a script, run it twice, and stop it once halfway, on a machine that doesn't matter.

**On the exam:** making accounts automatically is **user provisioning**. It saves time and treats everyone the same. The same script should also take accounts **away**, on somebody's last day.
