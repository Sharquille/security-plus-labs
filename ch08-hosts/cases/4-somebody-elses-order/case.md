# Somebody else's order

sections: 8.8, 4.3
objectives: 2.4 Privilege escalation; 4.1 Application security
new exam: 2.5, 4.5

## Complaint

"Ben says he saw Ana's address on our website. That can't be: you have to sign in to see an order. I tried it without signing in, and I got nothing."

## Your job

After you sign in, the browser sends a secret code with every click. Ana's code is `a7f3`, and Ben's is `b2c9`.

1. Go to a visitor's computer, in this window. The line will then start with `visitor:~#`: `./lab.sh shell visitor`
2. Be Ben, and look at his own order, 1042: `curl -b session=b2c9 "http://server/order?number=1042"`
3. Still as Ben, ask for the order before his.
4. Go to the server: `ssh server`
5. Repair the function `order`, so that people only see their own orders. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /srv/shop/shop.py`
6. Start the website again: `restart-shop`
7. Type `exit` once, and be Ben again. He must still see his own order, and no longer the other one.
8. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: Only the number changes: `curl -b session=b2c9 "http://server/order?number=1041"`
2. Task 5: The website knows **who** is asking. It never asks if this person **may** see this order.
3. Task 5: The function already gets the name, as `person`, but doesn't use it. Every order also has the name of its owner.
4. Task 5: So ask the database for an order with this number **and** this person. Replace the line that starts with `return` in `order` by this one, with the same four spaces in front: `return db.execute("SELECT number, person, what FROM orders WHERE number = ? AND person = ?", (number, person)).fetchall()`
5. Task 7: These are the commands from tasks 2 and 3. If nothing changed, don't forget task 6.

## Afterwards

Signing in answers "who are you?" That is **authentication**, and it worked. "May you see this?" is **authorization**, and nobody asked. The shop's owner had only tested the first one.

Harder numbers would not repair this. They only make it slower to guess. The check has to be there.

**In a real job:** this is one of the most common faults in web applications, and scanners often miss it: the page works perfectly, just for the wrong person. Test with **two** accounts.

**On the exam:** seeing the data of another person with the same rights is **horizontal** privilege escalation. Getting the rights of an administrator is vertical.

## Ways

### Repair the function

When you know where the mistake is.

- On **server**, open the program: `nano /srv/shop/shop.py`
- The new line in `order`: `return db.execute("SELECT number, person, what FROM orders WHERE number = ? AND person = ?", (number, person)).fetchall()`
- Start the website again: `restart-shop`

### Try many numbers, then repair with one line

When you test a website that you don't know. An attacker doesn't guess one number, but tries them all.

- On **visitor**, ask for a whole row of orders, as Ben: `for number in $(seq 1035 1045); do echo "$number: $(curl -s -b session=b2c9 "http://server/order?number=$number")"; done`
- On **server**, ask for the person too, and start the website again: `sed -i 's/WHERE number = ?", (number,))/WHERE number = ? AND person = ?", (number, person))/' /srv/shop/shop.py && restart-shop`
- On **visitor**, ask again. Only Ben's own order may be left: `for number in $(seq 1035 1045); do echo "$number: $(curl -s -b session=b2c9 "http://server/order?number=$number")"; done`
