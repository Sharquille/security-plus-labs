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
4. Compare them with the fingerprints of what is really installed, in the folder `/opt/tools`. `sha256sum` makes those.
5. Is a program something else than the maker made? Find out what is different, and put the maker's file in its place.
6. Make the new list, with only what the maker made. It is the file `/etc/allowed.sha256`, and has the fingerprints of all three programs.
7. Try the three programs again, as in task 2. Each one should say that it works.
8. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Go to the folder first, because the list has names without a folder: `cd /opt/tools && sha256sum *`
2. Task 4: For one of the two, your fingerprint is the same as the maker's. That one was really updated, and only the list is old.
3. Task 5: `diff` compares two files. See what was added: `diff /root/vendor/report /opt/tools/report`
4. Task 5: That isn't what the maker made. Put the maker's file there: `cp /root/vendor/report /opt/tools/report`
5. Task 6: Now all three are genuine. `>` writes what you saw in task 4 to a file: `cd /opt/tools && sha256sum * > /etc/allowed.sha256`
6. Task 7: If one doesn't start, compare its fingerprint with the list: `cat /etc/allowed.sha256`

## Afterwards

"Add whatever is there" would have allowed the changed program too. Somebody used the busy night, when everybody expected changes. The allow list did its job. The hurry nearly undid it.

The list and the update belong together: one change, one plan. "Update the allow list" was a step that nobody had written down.

**In a real job:** fingerprints get old with every update. So companies often allow by the maker's **signature** instead. Then new versions keep working, and changed ones still don't.

**On the exam:** an **allow list** names what may run, and stops the rest. A deny list names what may not, and lets the rest run. "Approved programs stopped after an update" points to an allow list with hashes.

## Ways

### Compare yourself

When you want to see what somebody added.

- On **web1**, make the fingerprints, and compare them with `vendor/fingerprints.txt`: `cd /opt/tools && sha256sum *`
- See what is different: `diff /root/vendor/report /opt/tools/report`
- Put the maker's file back: `cp /root/vendor/report /opt/tools/report`
- Make the new list: `cd /opt/tools && sha256sum * > /etc/allowed.sha256`

### Let the maker's list decide

Faster, and safer. The new list comes from the maker, and not from what happens to be on this computer.

- On **web1**, check every program against the maker's list. `FAILED` means that it isn't theirs: `cd /opt/tools && sha256sum -c /root/vendor/fingerprints.txt`
- Put the maker's file back: `cp /root/vendor/report /opt/tools/report`
- Use the maker's list: `cp /root/vendor/fingerprints.txt /etc/allowed.sha256`
