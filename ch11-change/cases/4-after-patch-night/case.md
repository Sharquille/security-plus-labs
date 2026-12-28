# After patch night

sections: 11.2, 8.1
objectives: 1.3 Allow lists/deny lists; 2.5 Application allow list; 1.3 Updating policies/procedures
new exam: 1.2, 4.1

## Complaint

"Last night we updated the programs on `web1`. This morning two of them don't start: 'not on the list'. The update changed them, of course. I'll add whatever is there to the list, and we can work again."

## Your job

`web1` only starts programs that are on its **allow list**. The list has a fingerprint of each one, so a changed program doesn't start.

1. Go to the server, in this window. The line will then start with `web1:~#`: `./lab.sh shell web1`
2. Try the three programs: `for name in till labels report; do run-allowed $name; done`
3. See the fingerprints that the maker published. The maker's files are in the same folder: `cat vendor/fingerprints.txt`
4. Compare them with the fingerprints of what is really installed: `cd /opt/tools && sha256sum *`
5. Is a program something else than the maker made? `diff` shows what is different. Put the maker's file in its place, with `cp`.
6. Make the new list with `sha256sum`, with only what the maker made. It is the file `/etc/allowed.sha256`.
7. Try the three programs again. Each one should say that it works: `for name in till labels report; do run-allowed $name; done`
8. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. For one program, your fingerprint is the same as the maker's new one. That one was updated, and only the list is old.
2. For the other, it is **not** the same. That isn't what the maker made. Read both, and see what was added: `diff /root/vendor/report /opt/tools/report`
3. Put the maker's file in its place: `cp /root/vendor/report /opt/tools/report`
4. Now all three are genuine. Make a new list: `cd /opt/tools && sha256sum * > /etc/allowed.sha256`
5. If one still doesn't start, compare its fingerprint with the list: `cat /etc/allowed.sha256`

## Afterwards

"Add whatever is there" would have allowed the changed program too. Somebody used the busy night, when everybody expected changes. The allow list did its job. The hurry nearly undid it.

The list and the update belong together: one change, one plan. "Update the allow list" was a step that nobody had written down.

**In a real job:** fingerprints get old with every update. So companies often allow by the maker's **signature** instead. Then new versions keep working, and changed ones still don't.

**On the exam:** an **allow list** names what may run, and stops the rest. A deny list names what may not, and lets the rest run. "Approved programs stopped after an update" points to an allow list with hashes.
