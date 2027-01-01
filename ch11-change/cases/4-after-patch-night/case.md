# After patch night

sections: 11.2, 8.1
objectives: 1.3 Allow lists/deny lists; 2.5 Application allow list; 1.3 Updating policies/procedures
new exam: 1.2, 4.1

## Complaint

"Last night we updated the programs on `web1`. This morning two of them don't start: 'not on the list'. The update changed them, of course. I'll add whatever is there to the list, and we can work again."

## Your job

`web1` only starts programs that are on its **allow list**. The list has a fingerprint (a **hash**) of each one, so a changed program doesn't start.

1. Go to the server, in this window. The line will then start with `web1:~#`: `./lab.sh shell web1`
2. Try the three programs: `checkout`, `labels` and `report`. The lab's `run-allowed` starts the one that you name. A `for` can do all three in one go: `for name in checkout labels report; do run-allowed $name; done`
3. See the fingerprints that the vendor, the company that makes the programs, published, in `vendor/fingerprints.txt`. `cat` shows them. The vendor's files are in the same folder: `cat vendor/fingerprints.txt`
4. Compare them with the fingerprints of what is really installed, in `/opt/tools`. Go to that folder first with `cd`, because the list has names without a folder. Then `sha256sum` makes them, and `*` means every file: `cd /opt/tools && sha256sum *`
5. See what somebody added to one of the programs. One of them is something else than the vendor made. `diff` compares the vendor's file in `/root/vendor` with the file of the same name, in place of NAME, in `/opt/tools`: `diff /root/vendor/NAME /opt/tools/NAME`
6. Put the vendor's file in its place with `cp`. First comes the file in `/root/vendor`, then the one with the same name, in place of NAME, in `/opt/tools`: `cp /root/vendor/NAME /opt/tools/NAME`
7. Make the new list, `/etc/allowed.sha256`. Now all three programs are genuine. Make their fingerprints as in task 4, and write them to that file with a `>`: `cd /opt/tools && sha256sum * > /etc/allowed.sha256`
8. Try the three programs again, as in task 2. Each one should say that it works: `for name in checkout labels report; do run-allowed $name; done`
9. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: For one of the two, your fingerprint is the same as the vendor's. That one was really updated, and only the list is old.
2. Task 5: Its fingerprint isn't the one that the vendor published. `labels` is the same in both lists, and so is `checkout`.
3. Task 8: If one doesn't start, compare its fingerprint with the list: `cat /etc/allowed.sha256`

## Afterwards

"Add whatever is there" would have allowed the changed program too. Somebody used the busy night, when everybody expected changes. The allow list did its job. The hurry nearly undid it.

The list and the update belong together: one change, one plan. "Update the allow list" was a step that nobody had written down.

**In a real job:** fingerprints get old with every update. So companies often allow by the vendor's **signature** instead. Then new versions keep working, and changed ones still don't.

**On the exam:** an **allow list** names what may run, and stops the rest. A deny list names what may not, and lets the rest run. "Approved programs stopped after an update" points to an allow list with hashes.

## Ways

### Compare yourself

When you want to see what somebody added.

- On **web1**, make the fingerprints, and compare them with `vendor/fingerprints.txt`: `cd /opt/tools && sha256sum *`
- See what is different: `diff /root/vendor/report /opt/tools/report`
- Put the vendor's file back: `cp /root/vendor/report /opt/tools/report`
- Make the new list: `cd /opt/tools && sha256sum * > /etc/allowed.sha256`

### Let the vendor's list decide

Faster, and safer. The new list comes from the vendor, and not from what happens to be on this computer.

- On **web1**, check every program against the vendor's list. `FAILED` means that it isn't theirs: `cd /opt/tools && sha256sum -c /root/vendor/fingerprints.txt`
- Put the vendor's file back: `cp /root/vendor/report /opt/tools/report`
- Use the vendor's list: `cp /root/vendor/fingerprints.txt /etc/allowed.sha256`
