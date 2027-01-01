# The wanted list

sections: 2.3
objectives: 2.4 Malware attacks; 1.4 Hashing; 4.4 Quarantine
new exam: 2.5

## Complaint

The security team sends every branch a list: "These three files steal passwords. Our list has their names and their fingerprints. Check your computers today." Your colleague already looked: "None of those names is here, so we're fine."

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Read the security team's list, `wanted.txt`. `cat` shows a short file: `cat wanted.txt`
3. Make a fingerprint of every file in the folder `downloads`. One of them is on the list, under another name. A fingerprint is a hash: the same content always gives the same one, whatever the file is called. `sha256sum` makes one, and `*` after the folder means every file in it: `sha256sum downloads/*`
4. Let the computer compare them with the list. Make the fingerprints with `sha256sum` again, and send them to `grep` with a `|`. With `-f fingerprints.txt`, it shows only the files whose fingerprint is on the list: `sha256sum downloads/* | grep -f fingerprints.txt`
5. Move that file from `downloads` to the folder `quarantine`. `mv` does it, with the name that you found in place of NAME. Leave the other files where they are: `mv downloads/NAME quarantine/`
6. Take away every right to open or start it. `chmod` wants one digit each for the owner, the group and everybody else, and 0 means none: `chmod 000 quarantine/NAME`
7. Look at the rights of that file now. `ls -l` shows them for everything in the folder `quarantine`. A file without any rights has only dashes in front: `ls -l quarantine`
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: The name isn't on the list, but the fingerprint is. Somebody changed the name, and the content stayed the same.
2. Task 7: The letters stand for rights: `r` is reading, `w` is writing, and `x` is starting. If you still see one, do task 6 again.

## Afterwards

A name is a label that anyone can change in a second. The hash comes from the content.

It works the other way round too: change one letter in the file, and it has a new hash that no list knows. So a match is proof, but **no match doesn't prove that a file is safe**.

**In a real job:** a list like this is a list of **indicators of compromise**: hashes, addresses and domain names. Security software checks thousands of computers against it in minutes. Put the file in quarantine first, so it can be examined. Delete it afterwards.

**On the exam:** finding known files by their hash is signature-based detection. New malware, or malware that changes itself (polymorphic), needs detection by behavior.

## Ways

### Find it, then move it

For one file. You see which one it is before you touch it.

- On **pc**, make a fingerprint of every file, and show only the ones on the list: `sha256sum downloads/* | grep -f fingerprints.txt`
- Move it, with its name in place of NAME: `mv downloads/NAME quarantine/`
- Take away every right: `chmod 000 quarantine/NAME`

### All in one go

When there are more wanted files, or when you do this every day.

- On **pc**, every file that is on the list loses its rights and moves. `cut` takes away the fingerprint, so only the name is left: `sha256sum downloads/* | grep -f fingerprints.txt | cut -c 67- | while read -r file; do chmod 000 "$file" && mv "$file" quarantine/; done`

### Search the whole computer

When you don't know in which folder it is.

- On **pc**, `find` gives every file to `sha256sum`: `find / -xdev -type f -exec sha256sum {} + 2>/dev/null | grep -f fingerprints.txt`
- Move it, with its name in place of NAME: `mv downloads/NAME quarantine/`
- Take away every right: `chmod 000 quarantine/NAME`
