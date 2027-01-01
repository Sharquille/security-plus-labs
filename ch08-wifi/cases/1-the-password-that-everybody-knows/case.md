# The password that everybody knows

sections: 4.8, 5.9, 8.4, 8.6
objectives: 4.1 AAA/Remote Authentication Dial-In User Service (RADIUS); 4.1 Wi-Fi Protected Access 3 (WPA3); 3.2 802.1X
new exam: 4.1, 4.5

## Complaint

"Mia left on Friday, and we closed her account the same hour. This morning she sat in her car in front of the shop, and she was on our Wi-Fi. How? It's the newest kind, WPA3."

## Your job

The lab has no radio. Its program `join` does what a laptop does, and tells you what happens. The login itself is real.

1. Go to the laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. Do what Mia did. She still has the old settings, in `shared.conf`. The lab's program `join` joins the Wi-Fi with the settings that you name: `join shared.conf`
3. Find out why that works. Read those settings with `cat`, and look for a name of a person: `cat shared.conf`
4. Go to the access point, the machine `ap`, with `ssh`: `ssh ap`
5. Open its settings, `/etc/hostapd.conf`, with `nano`. `SAE` is WPA3 with one password for everybody. Below it are four lines about the **RADIUS server**, the machine that checks accounts. They are off, because a `#` stands in front: `nano /etc/hostapd.conf`
6. Let it ask for an account. Delete the line with the shared password, `wpa_passphrase`. Take away the `#` in front of the four lines about the RADIUS server. And replace the line with `SAE` by the one below: `EAP` means that the RADIUS server decides. Ctrl+O and Enter saves, and Ctrl+X leaves: `wpa_key_mgmt=WPA-EAP-SHA256`
7. Let the access point use its new settings: `restart-wifi`
8. Type `exit` once to go back to the laptop, and try Mia's old settings again, as in task 2. Now they must fail: `join shared.conf`
9. Make sure that Ana can join. She still works here, and has an account. Her settings are in `ana.conf`, and `join` with those must work: `join ana.conf`
10. Try the account that Mia had. It is closed, so her settings, `mia.conf`, must fail: `join mia.conf`
11. See who tried to join, and when. That is what you gained: the RADIUS server now writes it down. It is the machine `radius`. `ssh` can run one command there, if you put it after the machine's name. `tail` shows the end of a file, here `/var/log/radius/radius.log`: `ssh radius tail /var/log/radius/radius.log`
12. Type `exit` until your own computer's name is back. Then see if it worked: `./lab.sh check`

## Hints

1. Task 3: There is only a password in it, and no name. So the access point can't know who it is, and there is nothing to close when somebody leaves.
2. Task 6: At the end, no line in that part has a `#` in front, except the titles. Is `wpa_passphrase` gone? A RADIUS server and a shared password don't go together.
3. Task 7: Does it say that there is a mistake? Then it also says in which line. Open the file again, and compare that line with the ones around it.
4. Task 9: If it says "The login got no answer", one of the four lines about the RADIUS server still has a `#`, or a letter is missing.
5. Task 11: The word after `Auth:` says how it went, `Login OK` or `Login incorrect`, and then comes the account.

## Afterwards

The shop closed Mia's account, but the Wi-Fi never asked for one. Everybody had the same password, so the only way to keep one person out was a new password for all.

Now the access point asks nobody for a shared password. It passes each login on to the **RADIUS** server, and that one says yes or no. Closing an account now closes the Wi-Fi too.

**In a real job:** a shared password is fine at home. A company with people who come and go uses accounts, and guests get a network of their own, away from the shop's computers.

**On the exam:** **WPA3-Personal** has one password, with **SAE** in place of the older PSK. **WPA3-Enterprise** has an account for each person, with **802.1X** and a **RADIUS** server. In 802.1X, the laptop is the supplicant, the access point is the authenticator, and RADIUS is the authentication server. "Trace and revoke per person" always means Enterprise.

## Ways

### In the editor

For one access point, and when you want to see what is around the line.

- On **ap**, open the settings and change them there: `nano /etc/hostapd.conf`
- Use them: `restart-wifi`

### With one command

When there are ten access points. `sed` changes lines without opening the file: `-i` saves it, `d` deletes a line, and `s` replaces the first piece by the second. It doesn't tell you if nothing fitted, so look afterwards.

- On **ap**, change all of it: `sed -i -e '/^wpa_passphrase/d' -e 's/^wpa_key_mgmt=.*/wpa_key_mgmt=WPA-EAP-SHA256/' -e '/8021x\|auth_server/s/^#//' /etc/hostapd.conf`
- See if it is right, without the comments: `grep -v '^#' /etc/hostapd.conf`
- Use it: `restart-wifi`
