# The search box that says too much

sections: 8.8, 8.9
objectives: 2.3 Structured Query Language injection (SQLi); 2.4 Injection; 4.1 Input validation
new exam: 2.5, 4.1

## Complaint

"You can search for tea on our website. That's all it does. The customers and their cards are in another table, and no page shows them. So nobody can get at those."

## Your job

1. Go to a visitor's computer, in this window. The line will then start with `visitor:~#`: `./lab.sh shell visitor`
2. Search the shop, `http://server/search`, for tea, as a customer would. `curl` gets a page. `-G` with `--data-urlencode` puts your search in the address, as `q=tea`: `curl -G http://server/search --data-urlencode "q=tea"`
3. Search again, as an attacker would. They don't type a word, but a piece of a database command. It closes the shop's own quotation mark, and adds a second question: `UNION SELECT` with the names and cards of the customers. Between the quotation marks comes this: `q=x' UNION SELECT name, card FROM customers --`. Type it with the same `curl`: `curl -G http://server/search --data-urlencode "q=x' UNION SELECT name, card FROM customers --"`
4. Go to the machine `server` with `ssh`: `ssh server`
5. Find the mistake in the website's program, `/srv/shop/shop.py`. Open it with `nano`, and look at the function `search`: it glues the visitor's words into the middle of a command for the database: `nano /srv/shop/shop.py`
6. In `search`, replace the line that starts with `return`, with the same four spaces in front. The command must end with `LIKE ?`, and after it, behind a comma, come the words: `("%" + words + "%",)`. That keeps the command and the words **apart**. Ctrl+O and Enter saves, and Ctrl+X leaves: `return db.execute("SELECT name, price FROM products WHERE name LIKE ?", ("%" + words + "%",)).fetchall()`
7. Start the website again: `restart-shop`
8. Type `exit` once to go back to the visitor's computer, and try the attack again, as in task 3. No card may appear: `curl -G http://server/search --data-urlencode "q=x' UNION SELECT name, card FROM customers --"`
9. Make sure that customers still find their tea. Search for it, as in task 2: `curl -G http://server/search --data-urlencode "q=tea"`
10. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 5: The `'` in the attack ends the text, and what follows becomes a **command**.
2. Task 5: The function `order`, just below it, does it right. It has a `?` in the command, and gives the value after it.
3. Task 6: Forbidding the `'` isn't the answer. Customers also search for "O'Brien's biscuits".
4. Task 8: If the cards still appear, look at your change again on the server, and don't forget to start the website again.

## Afterwards

Now the database gets the command first, and then the words. It never reads the words as a command, whatever is in them. This is a **parameterized query** (or prepared statement).

"No page shows it" was no protection. The program was allowed to read the cards, so anyone who could talk to the database through it could read them too.

**In a real job:** repair the program first. A web application firewall in front can stop the known tricks for the meantime. Then check the logs: did somebody use it before you found it?

**On the exam:** `' OR 1=1 --` or `UNION SELECT` in a log is **SQL injection**. The repair is parameterized queries. Input validation is a second layer on top, **on the server**. A check in the browser helps the customer, not you: the attacker doesn't use your page.

## Ways

### Repair the function

When you know where the mistake is.

- On **server**, open the program: `nano /srv/shop/shop.py`
- The new line in `search`: `return db.execute("SELECT name, price FROM products WHERE name LIKE ?", ("%" + words + "%",)).fetchall()`
- Start the website again: `restart-shop`

### Search the whole program first

In a big program, where this mistake is rarely alone.

- On **server**, show every database command with words glued into it: `grep -nE 'execute\(.*" *\+' /srv/shop/shop.py`
- Open the file at that line, with its number in place of NUMBER: `nano +NUMBER /srv/shop/shop.py`
- The new line in `search`: `return db.execute("SELECT name, price FROM products WHERE name LIKE ?", ("%" + words + "%",)).fetchall()`
- Start the website again: `restart-shop`

### Without an editor

When several servers have the same program.

- On **server**, change only this piece, and start the website again: `sed -i "s/LIKE '%\" + words + \"%'\")/LIKE ?\", (\"%\" + words + \"%\",))/" /srv/shop/shop.py && restart-shop`
- See the result: `grep -n 'LIKE' /srv/shop/shop.py`
