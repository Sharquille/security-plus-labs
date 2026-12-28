# The wanted list

sections: 2.3
objectives: 2.4 Trojan
new exam: 2.5

## Complaint

The security team sends every branch a list: "These three files steal passwords. Our list has their names and their fingerprints. Check your computers today." Your colleague already looked: "None of those names is here, so we're fine."

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Read the security team's list: `cat wanted.txt`
3. One of these files is in the folder `downloads`, under another name. Make a fingerprint of each file there with `sha256sum`, and find the one that is on the list.
4. Move that file to the folder `quarantine`. Leave the other files where they are.
5. Take away every right to open or start it. `ls -l quarantine` shows the rights, and a file without any has only dashes.
6. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: A fingerprint is a hash: the same content always gives the same one, whatever the file is called. Make them all at once: `sha256sum downloads/*`
2. Task 3: Comparing by eye takes long. This shows only the files whose fingerprint is on the list: `sha256sum downloads/* | grep -f fingerprints.txt`
3. Task 4: Use the name you found in place of NAME: `mv downloads/NAME quarantine/`
4. Task 5: `chmod` changes the rights: one digit each for the owner, the group and everybody else. 0 means none.
5. Task 5: With the name in place of NAME: `chmod 000 quarantine/NAME`

## Afterwards

A name is a label that anyone can change in a second. The hash comes from the content.

It works the other way round too: change one letter in the file, and it has a new hash that no list knows. So a match is proof, but **no match doesn't prove that a file is safe**.

**In a real job:** a list like this is a list of **indicators of compromise**: hashes, addresses and domain names. Security software checks thousands of computers against it in minutes. You put the file in quarantine instead of deleting it, so it can be examined.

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
