# Friday evening

sections: 11.2
objectives: 1.3 Backout plan; 1.3 Version control; 1.3 Impact analysis
new exam: 1.2

## Complaint

"The website on `web1` is down since yesterday evening! Several people changed its settings this week. I have a copy from Monday, I'll just put that back."

## Your job

Monday's copy would also undo the changes that were good. One of those is a security repair.

1. Go to the server, in this window. The line will then start with `web1:~#`: `./lab.sh shell web1`
2. Go to the folder with the settings, `/etc/nginx`, with `cd`. They are kept in Git, which remembers every change: `cd /etc/nginx`
3. See the history in short, newest first. That is `git log`, with `--oneline` for one line each: `git log --oneline`
4. See what each change did, and find the one that broke the website. `git log -p` shows it. Lines with `-` went away, and lines with `+` are new. The arrow keys move, and `q` leaves: `git log -p`
5. Undo **only that change**. `git revert` does it, with the code of the change in place of CODE. `--no-edit` skips the question for a message. The history keeps both the mistake and its repair: `git revert --no-edit CODE`
6. Let the web server load the repaired settings. It only reads them when you tell it to. Its program is `nginx`: `-t` checks them first, and `-s reload` loads them. `&&` between the two means "only if that went well": `nginx -t && nginx -s reload`
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: Visitors use port 80. Which change moved the website to another port?
2. Task 5: In the short list from task 3, every change has its code in front of it.

## Afterwards

You undid one change out of four, and kept the security repair. With a copy of the whole file, that isn't possible.

The history still shows the mistake **and** the repair. That matters: next month somebody will ask what happened that evening.

Look at the message of the bad change again: "Quick change, will explain on Monday". No test, no reason, on a Friday evening. The change wasn't the real problem.

**In a real job:** before a change, write down what you do, how you test it, and how you go back. If you can't say how to go back, you aren't ready.

**On the exam:** the way back is the **backout plan**. Changes happen in the **maintenance window**, after approval, and with a test. A list of every version is **version control**.

## Ways

### Read the history

When there are only a few changes.

- On **web1**, go to the settings: `cd /etc/nginx`
- See what each change did: `git log -p`
- Undo the bad one, with its code in place of CODE: `git revert --no-edit CODE`
- Check, and load: `nginx -t && nginx -s reload`

### Search for the words

When there are hundreds of changes, and you know what is wrong. The website listens on 8080, so who wrote that?

- On **web1**, show only changes that added or removed this text: `cd /etc/nginx && git log --oneline -S 'listen 8080'`
- Undo it, with its code in place of CODE: `git revert --no-edit CODE`
- Check, and load: `nginx -t && nginx -s reload`

### Let Git search

When you can test if it works, but don't know what the mistake looks like. Git halves the history each time, so a thousand changes take ten tests. The files change while it searches, so load nothing until it is done.

- On **web1**, say that it is bad now, and was good three changes ago: `cd /etc/nginx && git bisect start HEAD HEAD~3`
- Give it the test: `git bisect run grep -q 'listen 80;' nginx.conf`
- Go back to the newest version: `git bisect reset`
- Undo the change that it found, with its code in place of CODE: `git revert --no-edit CODE`
- Check, and load: `nginx -t && nginx -s reload`
