# Too many rights

sections: 4.1, 4.3, 4.7
objectives: 4.6 Permission assignments and implications; 4.6 Least privilege; 2.5 Least privilege
new exam: 3.2, 4.5

## Complaint

Ben moved from finance to support in October. He writes: "I can't open the support answers. And something odd: I can still see what everybody earns." His manager adds: "Just give him access to everything, then he can work."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See which groups Ben is in. `id` shows it for the name that you give: `id ben`
3. See which group each folder in `/srv` belongs to. `ls -l` shows it in the fourth column: `ls -l /srv`
4. Take Ben out of the group that he no longer needs, in place of GROUP. `gpasswd` does it, and `-d` takes a person out: first the person, then the group: `gpasswd -d ben GROUP`
5. Add him to the group that he needs now, in place of GROUP. `usermod` does it with `-aG`. The `a` means "add". Without it, `-G` replaces all his groups, and he loses the shop folder: `usermod -aG GROUP ben`
6. See if Ben can now read `/srv/support/answers.txt`, the support answers. `su ben -c` runs a command as Ben. Put that command between quotation marks: here it is `cat`, with the file: `su ben -c 'cat /srv/support/answers.txt'`
7. Make sure that he can no longer see what everybody earns, `/srv/payroll/salaries.csv`. Try it in the same way. `Permission denied` is the right answer here: `su ben -c 'cat /srv/payroll/salaries.csv'`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: The folders are fine, so don't change them. Rights come with the **group**. Ben moved from finance to support, but one of his groups didn't.
2. Task 5: Look at the folders in task 3. He needs the answers for customers, and that folder belongs to the group `support`.
3. Task 7: If he still can, look at his groups again, as in task 2.

## Afterwards

You changed two lines in one list, and no file at all. That is why companies give rights to groups: the role changes, and the rights follow.

Ben's old rights stayed because nobody asked for them to go. People complain about access they miss, never about access they have too much of.

**In a real job:** twice a year or so, every manager confirms who still needs what. That is an **access review**, which the exam calls **attestation**. Moves inside the company are what it finds most.

**On the exam:** the rule you applied is **least privilege**. Rights that follow the job are role-based access control (RBAC). Rights that pile up after every move are **creeping privileges**, also called privilege creep.

## Ways

### Out of one, into the other

When you change one person. It says exactly what changes, and leaves the other groups alone.

- On **server**, see the groups that he has: `id ben`
- Take him out of finance: `gpasswd -d ben finance`
- Add him to support. Never forget the `-a`: `usermod -aG support ben`

### Set the whole list

When you know every group that somebody should have, for example from a list of roles. It also removes old groups that you didn't know about.

- On **server**, these become all his groups. One that you forget is gone: `usermod -G shop,support ben`
- See the result: `id ben`

### Start from the team

When you check who is in a team, and not one person.

- On **server**, see who is in each group: `getent group finance support`
- `gpasswd` can do both, and can't remove other groups by accident: `gpasswd -d ben finance; gpasswd -a ben support`
