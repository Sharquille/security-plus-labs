# Somebody else's order

sections: 8.8, 4.3
objectives: 2.4 Privilege escalation; 4.1 Application security
new exam: 2.5, 4.5

## Complaint

"Ben says he saw Ana's address on our website. That can't be: you have to sign in to see an order. I tried it without signing in, and I got nothing."

## Your job

After you sign in, the browser sends a secret code with every click. Ana's code is `a7f3`, and Ben's is `b2c9`.

1. Go to a visitor's computer, in this window. The line will then start with `visitor:~#`: `./lab.sh shell visitor`
2. Be Ben, and look at his own order, 1042. `curl` gets the page `http://server/order?number=1042`. After `-b` comes the cookie that says who you are: Ben's is `session=b2c9`. Put the address between quotation marks: `curl -b session=b2c9 "http://server/order?number=1042"`
3. Still as Ben, ask for the order before his. Only the number changes: `curl -b session=b2c9 "http://server/order?number=1041"`
4. Go to the machine `server` with `ssh`: `ssh server`
5. Look at the function `order` in the website's program, `/srv/shop/shop.py`. Open it with `nano`. The function gets the name of who is asking, as `person`, but never uses it. So nobody asks if this person **may** see this order: `nano /srv/shop/shop.py`
6. Ask the database for an order with this number **and** this person. In `order`, change the line that starts with `return`: add `AND person = ?` to the command, and `person` to the values after it. Keep the four spaces in front. Ctrl+O and Enter saves, and Ctrl+X leaves: `return db.execute("SELECT number, person, what FROM orders WHERE number = ? AND person = ?", (number, person)).fetchall()`
7. Start the website again: `restart-shop`
8. Type `exit` once to go back to the visitor's computer, and be Ben again, as in task 2. He must still see his own order, 1042: `curl -b session=b2c9 "http://server/order?number=1042"`
9. Make sure that he no longer sees the other one, 1041. Try it as in task 3: `curl -b session=b2c9 "http://server/order?number=1041"`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 6: Every order also has the name of its owner. The database now only gives an order back if both fit.
2. Task 9: If nothing changed, look at your change again on the server, and don't forget to start the website again.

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
