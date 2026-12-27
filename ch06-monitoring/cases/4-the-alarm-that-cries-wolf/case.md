# The alarm that cries wolf

sections: 6.3, 7.3
objectives: 4.5 IDS/IPS; 4.4 Alert tuning
new exam: 4.1, 4.4

## Complaint

"Our new alarm for the website goes off all night. It's always our own `monitor`, which only asks if the shop is awake. Everybody ignores the alarm now. Can you just switch it off for that address, or completely?"

## Your job

1. Go to the sensor, in this window. The line will then start with `sensor:~#`: `./lab.sh shell sensor`
2. Play last night's recording through the alarm. 10.6.0.30 is `monitor`, and 10.6.0.40 is a visitor: `try-rule`
3. See what the two really asked for: `tcpdump -n -q -A -r shop.pcap | grep -o 'GET [^ ]*' | sort | uniq -c`
4. Change the rule, so that it goes off for the attack, and stays quiet for normal questions. Don't use addresses: the next attack comes from somewhere else. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano shop.rules`
5. Try it again with `try-rule`. When only the visitor is left, type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Two requests start with `/files`. One is `/files/health`, and is harmless. The other tries to climb out of the website's folder with `../`, to read a file of the server itself.
2. The rule looks for the word between the quotation marks after `content:`. Now that is `/files`, so it fits both.
3. What does only the attack have? Put that between the quotation marks: `content:"../";`

## Afterwards

An alarm that is always on is as good as no alarm: people stop looking. This is **alert fatigue**.

Leaving out one address would have been quicker, and worse. If somebody takes over `monitor` one day, the alarm would stay silent. Your rule describes the **attack**, not the person.

**In a real job:** after each change, play an old attack through the rule, as you did here. A rule that is quiet because it is broken looks just like a rule that works.

**On the exam:** an alarm without an attack is a **false positive**. An attack without an alarm is a false negative. The attack you saw is **directory traversal**. An IDS only warns, and an IPS also stops the traffic.
