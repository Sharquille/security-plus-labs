# Too many rights

sections: 4.1, 4.7
objectives: 4.6 Permission assignments and implications; 4.6 Least privilege; 2.5 Least privilege
new exam: 3.2, 4.5

## Complaint

Ben moved from finance to support in October. He writes: "I can't open the support answers. And something odd: I can still see what everybody earns." His manager adds: "Just give him access to everything, then he can work."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See which groups Ben is in, with `id`, and which group each folder in `/srv` belongs to, with `ls -l`.
3. Take Ben out of the group that he no longer needs. The tool is `gpasswd`.
4. Add him to the group that he needs now, with `usermod`. He must also keep the shop folder, which everybody uses.
5. Look through Ben's eyes. He should see the support answers: `su ben -c 'cat /srv/support/answers.txt'`
6. See in the same way that he can no longer read `/srv/payroll/salaries.csv`.
7. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: Ben's groups: `id ben`
2. Task 2: The folders, with the group in the fourth column: `ls -l /srv`
3. Task 3: The folders are fine, so don't change them. Rights come with the **group**. Ben moved from finance to support, but one of his groups didn't.
4. Task 3: `-d` takes a person out of a group: `gpasswd -d ben finance`
5. Task 4: Look out: `-G` alone replaces all his groups, and then he loses `shop`. `-a` means "add".
6. Task 4: The whole command: `usermod -aG support ben`
7. Task 6: `Permission denied` is the right answer here: `su ben -c 'cat /srv/payroll/salaries.csv'`

## Afterwards

You changed two lines in one list, and no file at all. That is why companies give rights to groups: the role changes, and the rights follow.

Ben's old rights stayed because nobody asked for them to go. People complain about access they miss, never about access they have too much of.

**In a real job:** twice a year or so, every manager confirms who still needs what. That is an **access review**. Moves inside the company are what it finds most.

**On the exam:** rights that pile up after every move are **privilege creep** (your notes say "creeping privileges"). Rights that follow the job are role-based access control (RBAC). The rule you applied is **least privilege**.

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
