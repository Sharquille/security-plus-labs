# Repair, then scan again

sections: 7.1, 7.2, 8.7
objectives: 4.3 Validation of remediation; 4.3 Rescanning; 4.3 Exceptions and exemptions; 4.3 Compensating controls; 2.3 Cryptographic
new exam: 2.4, 4.3

## Complaint

Our payment processor writes: "Your shop accepts TLS 1.0 and 1.1. Those are too old and no longer allowed. Send us a new scan that shows it is repaired." The web designer says: "I switched it off last week, I'm sure."

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. See for yourself which versions the shop accepts. `nmap` has a script for that, `ssl-enum-ciphers`. Name it after `--script`, then the port of HTTPS after `-p`, and then the machine, `shop`: `nmap --script ssl-enum-ciphers -p 443 shop`
3. Go to the machine `shop` with `ssh`: `ssh shop`
4. Make its web server allow only TLS 1.2 and 1.3. Open its settings, `/etc/nginx/nginx.conf`, with `nano`. Find the line that starts with `ssl_protocols`, and delete `TLSv1` and `TLSv1.1` from it. Keep the semicolon at the end. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/nginx/nginx.conf`
5. Let the web server load the new settings. It only reads them when you tell it to. Its program is `nginx`: `-t` checks them first, and `-s reload` loads them. `&&` between the two means "only if that went well": `nginx -t && nginx -s reload`
6. Type `exit` once to go back to the scanner, and scan again, as in task 2. TLS 1.0 and 1.1 must be gone: `nmap --script ssl-enum-ciphers -p 443 shop`
7. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 4: The line becomes: `ssl_protocols TLSv1.2 TLSv1.3;`
2. Task 6: Look for the lines `TLSv1.0:` and `TLSv1.1:`. If they are still there, the web server didn't load your change.

## Afterwards

"I'm sure" isn't proof, and neither is a changed file. If you forget to load the new settings, the file is right and the shop is still wrong. Only a new scan **from outside** shows what customers and attackers get.

Very old phones can't reach the shop now. Somebody has to decide that on purpose. Here the payment processor did, because the rules for card payments (PCI DSS) ask for it.

**In a real job:** a finding is closed when the second scan is clean, not when somebody says so. Keep both scans: together they are the evidence.

**On the exam:** find, rank, repair, **rescan**, report. When a repair isn't possible, you need an **exception** with an end date, and a **compensating control**, such as a filter that blocks the attack.

## Ways

### On the shop itself

For one server. You see the other settings around it.

- On **shop**, open the settings: `nano /etc/nginx/nginx.conf`
- Take `TLSv1` and `TLSv1.1` out of the line with `ssl_protocols`.
- Check them, and load them: `nginx -t && nginx -s reload`

### From where you scan

When ten web servers have the same fault. You repair and scan from one place.

- On **scanner**, see the line: `ssh shop grep -n ssl_protocols /etc/nginx/nginx.conf`
- Take the two old versions out, check, and load: `ssh shop "sed -i 's/TLSv1 TLSv1.1 //' /etc/nginx/nginx.conf && nginx -t && nginx -s reload"`
- Scan again: `nmap --script ssl-enum-ciphers -p 443 shop`
