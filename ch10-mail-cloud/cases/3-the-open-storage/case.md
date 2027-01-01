# The open storage

sections: 10.4
objectives: 2.3 Cloud-specific; 2.3 Misconfiguration; 3.1 Responsibility matrix
new exam: 2.4, 3.1

## Complaint

"The logo didn't show on our website, so the designer changed a setting in the cloud storage. Now it shows. And the cloud company looks after security, that's what we pay them for."

## Your job

The storage here is a small program. It reads its rules the way Amazon's S3 writes them.

1. Go to the partner's computer, in this window. It is a stranger on the internet. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. Get the logo, which everybody may see, from `http://storage/public/logo.txt`. `curl` gets it: `curl http://storage/public/logo.txt`
3. Try to get the customer list in the same way. Only finance may see it, and you are still a stranger. It is in `private/customers.csv`: `curl http://storage/private/customers.csv`
4. Go to the machine `storage` with `ssh`: `ssh storage`
5. Open the rules, `/srv/policy.json`, with `nano`. The first one is meant for the logo. But its `Resource` ends with `shop-files/*`, and that is every file there is: `nano /srv/policy.json`
6. Change that one line, so the rule is only for the folder with the logo. Put its name, in place of FOLDER, and a `/` between `shop-files/` and the `*`. A change works at once. Ctrl+O and Enter saves, and Ctrl+X leaves: `"Resource": "arn:aws:s3:::shop-files/FOLDER/*"`
7. Type `exit` once to be the stranger again, and ask for the customer list, as in task 3. It must now be refused: `curl http://storage/private/customers.csv`
8. Make sure that the logo still appears. Get it, as in task 2: `curl http://storage/public/logo.txt`
9. Make sure that finance can still read the list. `curl` shows who you are with `-H`, and finance's key is `X-Key: key-finance-31`, between quotation marks. Get the list with it: `curl -H "X-Key: key-finance-31" http://storage/private/customers.csv`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 5: Each block is one rule. `Principal` says who, `Action` says what they may do, and `Resource` says with which files. `*` means everybody, or everything.
2. Task 6: In task 2, the address of the logo was `http://storage/public/logo.txt`. So its folder is `public`.
3. Task 7: A stranger must get `Access denied`. If not, look at the rules again: every other rule stays as it is.

## Afterwards

One star too many, and the customer list was on the internet. Nothing was hacked, and nothing looked broken.

The cloud company did its part: the machines, the building, the network. **Who may see your files** is your part, always. That split is the **shared responsibility model**, and the table that shows it is the **responsibility matrix**.

**In a real job:** turn on "block all public access" for everything, and put public files in a storage of their own. Then one mistake can't open the private ones. And check if strangers already got the list, because then you may have to tell the customers.

**On the exam:** data in a public storage is a **misconfiguration**, not an attack. With rented machines (**IaaS**) you look after the most yourself, with a finished program such as web mail (**SaaS**) the least. Your data and your accounts are your job in all of them.

## Ways

### With the editor

When you want to read all rules first.

- On **storage**, open the rules: `nano /srv/policy.json`
- The new line in the first rule: `"Resource": "arn:aws:s3:::shop-files/public/*"`

### Test everybody at once

When you want to be sure. You see for each person what they get: 200 means that it opens, and 403 that it is refused.

- On **partner**, try the list as a stranger, the designer and finance: `for key in none key-design-77 key-finance-31; do echo "$key: $(curl -s -o /dev/null -w '%{http_code}' -H "X-Key: $key" http://storage/private/customers.csv)"; done`
- On **storage**, change only the end of that one line: `sed -i 's#shop-files/\*"#shop-files/public/*"#' /srv/policy.json`
- On **partner**, try again. Only finance may have 200: `for key in none key-design-77 key-finance-31; do echo "$key: $(curl -s -o /dev/null -w '%{http_code}' -H "X-Key: $key" http://storage/private/customers.csv)"; done`
