# The open storage

sections: 10.4
objectives: 2.3 Cloud-specific; 2.3 Misconfiguration; 3.1 Responsibility matrix
new exam: 2.4, 3.1

## Complaint

"The logo didn't show on our website, so the designer changed a setting in the cloud storage. Now it shows. And the cloud company looks after security, that's what we pay them for."

## Your job

The storage here is a small program. It reads its rules the way Amazon's S3 writes them.

1. Go to the partner's computer, in this window. It is a stranger on the internet. The line will then start with `partner:~#`: `./lab.sh shell partner`
2. Get the logo, which everybody may see: `curl http://storage/public/logo.txt`
3. Now try the customer list, which only finance may see: `curl http://storage/private/customers.csv`
4. Go to the storage: `ssh storage`
5. Correct the rules. A change works at once. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /srv/policy.json`
6. Type `exit` once, so you are the stranger again. The customer list must now be refused: `curl http://storage/private/customers.csv`
7. Everybody must still see the logo: `curl http://storage/public/logo.txt`
8. Finance must still read the list. This is finance: `curl -H "X-Key: key-finance-31" http://storage/private/customers.csv`
9. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Each block is one rule. `Principal` says who, `Action` says what they may do, and `Resource` says with which files. `*` means everybody, or everything.
2. The first rule is meant for the logo. But its `Resource` ends with `shop-files/*`, and that is every file there is.
3. Make it only the public folder: `"Resource": "arn:aws:s3:::shop-files/public/*"`. Ctrl+O and Enter saves, and Ctrl+X leaves.
4. A stranger must get `Access denied` for the customer list. If not, look at the rules again: every other rule stays as it is.

## Afterwards

One star too many, and the customer list was on the internet. Nothing was hacked, and nothing looked broken.

The cloud company did its part: the machines, the building, the network. **Who may see your files** is your part, always. That split is the **shared responsibility model**.

**In a real job:** turn on "block all public access" for everything, and put public files in a storage of their own. Then one mistake can't open the private ones. And check if strangers already got the list, because then you may have to tell the customers.

**On the exam:** data in a public storage is a **misconfiguration**, not an attack. With rented machines (**IaaS**) you look after the most yourself, with a finished program such as web mail (**SaaS**) the least. Your data and your accounts are your job in all of them.
