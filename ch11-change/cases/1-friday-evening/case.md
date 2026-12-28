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
3. See who changed what: `git log --oneline`
4. Find the change that broke the website. This shows what each one did. The arrow keys move, and `q` leaves: `git log -p`
5. Undo **only that one**, with `git revert`.
6. Check the settings, and load them: `nginx -t && nginx -s reload`
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. The newest change is on top. Lines with `-` went away, and lines with `+` are new.
2. Visitors use port 80. Which change moved the website to another port?
3. Every change has a short code in front of it. Undo the bad one, with its code in place of CODE: `git revert --no-edit CODE`
4. Look at the list again. The bad change is still there, and above it is a new one that undoes it: `git log --oneline`

## Afterwards

You undid one change out of four, and kept the security repair. With a copy of the whole file, that isn't possible.

The history still shows the mistake **and** the repair. That matters: next month somebody will ask what happened that evening.

Look at the message of the bad change again: "Quick change, will explain on Monday". No test, no reason, on a Friday evening. The change wasn't the real problem.

**In a real job:** before a change, write down what you do, how you test it, and how you go back. If you can't say how to go back, you aren't ready.

**On the exam:** the way back is the **backout plan**. Changes happen in the **maintenance window**, after approval, and with a test. A list of every version is **version control**.
