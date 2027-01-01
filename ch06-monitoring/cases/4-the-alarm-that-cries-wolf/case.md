# The alert that cries wolf

sections: 6.3, 7.3
objectives: 4.5 IDS/IPS; 4.4 Alert tuning; 2.4 Directory traversal
recording: sensor shop.pcap
new exam: 4.1, 4.4

## Complaint

"Our new alert for the website goes off all night. It's always our own `monitor`, which only asks if the shop is awake. Everybody ignores the alert now. Can you just switch it off for that address, or completely?"

## Your job

The recording also opens in Wireshark, if you have it on your own computer. In a second window, type: `./lab.sh wireshark`

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Play last night's recording through the **IDS**, the system that raises the alerts. 10.6.0.30 is `monitor`, and 10.6.0.40 is a visitor: `try-rule`
3. See what the two really asked for, and how often. That is in the recording `shop.pcap`. `tcpdump` reads it with `-r`, and `-A` shows the text. Each request starts with `GET`, so `grep -o` with `'GET [^ ]*'` keeps that word and everything up to the next space. `sort` and `uniq -c` count them: `tcpdump -n -q -A -r shop.pcap | grep -o 'GET [^ ]*' | sort | uniq -c`
4. Change the rule, so that it goes off for the attack and stays quiet for normal questions. It is in `shop.rules`, which you open with `nano`. The IDS looks for the text between the quotation marks after `content:`. Put something there that only the attack has. Don't use addresses, because the next attack comes from somewhere else. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano shop.rules`
5. Play the recording through the IDS again. Only the visitor may be left: `try-rule`
6. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: Two requests start with `/files`. One is `/files/health`, and is harmless. The other tries to climb out of the website's folder, to read a file of the server itself.
2. Task 4: The rule looks for the word between the quotation marks after `content:`. Now that is `/files`, so it fits both.
3. Task 4: Only the attack has `../`, to climb out of the website's folder. So the rule gets `content:"../";`. Keep the quotation marks and the semicolon.

## Afterwards

An alert that always goes off is as good as no alert: people stop looking. This is **alert fatigue**.

Leaving out one address would have been quicker, and worse. If somebody takes over `monitor` one day, the alert would stay silent. Your rule describes the **attack**, not the person.

**In a real job:** after each change, play an old attack through the rule, as you did here. A rule that is quiet because it is broken looks just like a rule that works.

**On the exam:** an alert without an attack is a **false positive**. An attack without an alert is a false negative. The attack you saw climbs out of the website's folder with `../`. That is **directory traversal**. An IDS only warns, and an IPS also stops the traffic.

## Ways

### Look, then write

When you don't know the attack yet.

- On **sensor**, see what was asked: `tcpdump -n -q -A -r shop.pcap | grep -o 'GET [^ ]*' | sort | uniq -c`
- Change the word after `content:` into `../`: `nano shop.rules`
- Try it: `try-rule`

### Without an editor

When several sensors have the same rule.

- On **sensor**, put the other word in, and try it: `sed -i 's#content:"/files"#content:"../"#' shop.rules && try-rule`

### Look in Wireshark first

When you want to see whole requests, with everything that the visitor sent.

- On your own computer, open the recording: `./lab.sh wireshark`
- Type this in the filter bar on top, and press Enter. If only the attack is left, these are the right characters for the rule too: `http.request.uri contains "../"`
- On **sensor**, put them in the rule, and try it: `sed -i 's#content:"/files"#content:"../"#' shop.rules && try-rule`

### Also find the attack in disguise

In a real job. A web address can have `%2f` in place of `/`, and then the simple rule sees nothing.

- On **sensor**, use a pattern that fits both, and try it: `sed -i 's#content:"/files"#pcre:"/\\.\\.(\\/|%2f)/i"#' shop.rules && try-rule`
