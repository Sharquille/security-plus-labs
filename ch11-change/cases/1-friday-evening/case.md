# Friday evening

sections: 11.2
objectives: 1.3 Backout plan; 1.3 Version control; 1.3 Impact analysis
new exam: 1.2

## Complaint

"The website on `web1` is down since yesterday evening! Several people changed its settings this week. I have a copy from Monday, I'll just put that back."

## Your job

Monday's copy would also undo the changes that were good. One of those is a security repair.

1. Go to the server, in this window. The line will then start with `web1:~#`: `./lab.sh shell web1`
2. The settings are kept in Git, which remembers every change. Go to their folder: `cd /etc/nginx`
3. Find the change that broke the website. `git log` shows the history, and with `-p` also what each change did.
4. Undo **only that one**, with `git revert`. The history must keep both the mistake and its repair.
5. Let the web server nginx check its settings, and then load them.
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: The history in short, newest first: `git log --oneline`
2. Task 3: With what each change did. Lines with `-` went away, and lines with `+` are new. The arrow keys move, and `q` leaves: `git log -p`
3. Task 3: Visitors use port 80. Which change moved the website to another port?
4. Task 4: Every change has a short code in front of it. Use the code of the bad one in place of CODE: `git revert --no-edit CODE`
5. Task 5: `-t` tests the settings, and `-s reload` loads them: `nginx -t && nginx -s reload`

## Afterwards

You undid one change out of four, and kept the security repair. With a copy of the whole file, that isn't possible.

The history still shows the mistake **and** the repair. That matters: next month somebody will ask what happened that evening.

Look at the message of the bad change again: "Quick change, will explain on Monday". No test, no reason, on a Friday evening. The change wasn't the real problem.

**In a real job:** before a change, write down what you do, how you test it, and how you go back. If you can't say how to go back, you aren't ready.

**On the exam:** the way back is the **backout plan**. Changes happen in the **maintenance window**, after approval, and with a test. A list of every version is **version control**.
