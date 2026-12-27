# The wanted list

sections: 2.3
objectives: 2.4 Trojan
new exam: 2.5

## Complaint

The security team sends every branch a list: "These three files steal passwords. Our list has their names and their fingerprints. Check your computers today." Your colleague already looked: "None of those names is here, so we're fine."

## Your job

1. Go to the pc, in this window. The line will then start with `pc:~#`: `./lab.sh shell pc`
2. Read the list, then look at the files: `cat wanted.txt` and `ls downloads`
3. One of the wanted files is here under another name. Find it by its fingerprint, not by its name.
4. Put it away safely: move it to the folder `quarantine`, and take away every right to open or start it. Leave the other files alone.
5. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. A fingerprint is a hash: the same content always gives the same one, whatever the file is called. Make one for each file: `sha256sum downloads/*`
2. Comparing by eye takes long. This shows only the files whose fingerprint is on the list: `sha256sum downloads/* | grep -f fingerprints.txt`
3. Move it, with the name you found in place of NAME: `mv downloads/NAME quarantine/`
4. Take all rights away: `chmod 000 quarantine/NAME`

## Afterwards

A name is a label that anyone can change in a second. The hash comes from the content.

It works the other way round too: change one letter in the file, and it has a new hash that no list knows. So a match is proof, but **no match doesn't prove that a file is safe**.

**In a real job:** a list like this is a list of **indicators of compromise**: hashes, addresses and domain names. Security software checks thousands of computers against it in minutes. You put the file in quarantine instead of deleting it, so it can be examined.

**On the exam:** finding known files by their hash is signature-based detection. New malware, or malware that changes itself (polymorphic), needs detection by behavior.
