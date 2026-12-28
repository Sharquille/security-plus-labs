# Too many rights

sections: 4.1, 4.7
objectives: 4.6 Permission assignments and implications; 4.6 Least privilege; 2.5 Least privilege
new exam: 3.2, 4.5

## Complaint

Ben moved from finance to support in October. He writes: "I can't open the support answers. And something odd: I can still see what everybody earns." His manager adds: "Just give him access to everything, then he can work."

## Your job

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See which groups Ben is in: `id ben`
3. See which group each folder belongs to: `ls -l /srv`
4. Take Ben out of the group that he no longer needs, with `gpasswd`.
5. Add him to the group that he needs now, with `usermod`. He must also keep the shop folder, which everybody uses.
6. Look through Ben's eyes. He should see the support answers: `su ben -c 'cat /srv/support/answers.txt'`
7. And he should no longer see what everybody earns: `su ben -c 'cat /srv/payroll/salaries.csv'`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. The folders are fine, so don't change them. Rights come with the **group**. Ben is still in `finance`, and never got into `support`.
2. Take him out of one group: `gpasswd -d ben finance`
3. Add him to the other. The `-a` matters: without it, `-G` replaces all his groups, and he loses `shop`: `usermod -aG support ben`

## Afterwards

You changed two lines in one list, and no file at all. That is why companies give rights to groups: the role changes, and the rights follow.

Ben's old rights stayed because nobody asked for them to go. People complain about access they miss, never about access they have too much of.

**In a real job:** twice a year or so, every manager confirms who still needs what. That is an **access review**. Moves inside the company are what it finds most.

**On the exam:** rights that pile up after every move are **privilege creep** (your notes say "creeping privileges"). Rights that follow the job are role-based access control (RBAC). The rule you applied is **least privilege**.
