# Repair, then scan again

sections: 7.1, 7.2
objectives: 4.3 Validation of remediation; 4.3 Rescanning; 2.3 Cryptographic
new exam: 2.4, 4.3

## Complaint

The card company writes: "Your shop accepts TLS 1.0 and 1.1. Those are too old and no longer allowed. Send us a new scan that shows it is repaired." The web designer says: "I switched it off last week, I'm sure."

## Your job

1. Go to the scanner, in this window. The line will then start with `scanner:~#`: `./lab.sh shell scanner`
2. See for yourself which versions the shop accepts: `nmap --script ssl-enum-ciphers -p 443 shop`
3. Go to the shop, and make its web server allow only TLS 1.2 and 1.3: `ssh shop`
4. Type `exit` once, so you are back on the scanner, and scan again: `nmap --script ssl-enum-ciphers -p 443 shop`
5. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. In the scan, look for the lines `TLSv1.0:` and `TLSv1.1:`. They must disappear.
2. On the shop, the web server's settings are in one file. Ctrl+O and Enter saves, and Ctrl+X leaves: `nano /etc/nginx/nginx.conf`
3. Find the line that starts with `ssl_protocols`. Delete `TLSv1` and `TLSv1.1` from it, and keep the semicolon at the end.
4. The program only reads its settings when you tell it to. Check them, then load them: `nginx -t && nginx -s reload`

## Afterwards

"I'm sure" isn't proof, and neither is a changed file. If you forget to load the new settings, the file is right and the shop is still wrong. Only a new scan **from outside** shows what customers and attackers get.

Very old phones can't reach the shop now. Somebody has to decide that on purpose. Here the card company did.

**In a real job:** a finding is closed when the second scan is clean, not when somebody says so. Keep both scans: together they are the evidence.

**On the exam:** find, rank, repair, **rescan**, report. When a repair isn't possible, you need an **exception** with an end date, and a **compensating control**, such as a separate network.
