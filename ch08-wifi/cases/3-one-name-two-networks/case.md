# One name, two networks

sections: 8.5, 8.6, 8.4
objectives: 2.4 Wireless; 3.2 EAP (Extensible Authentication Protocol); 4.1 AAA/Remote Authentication Dial-In User Service (RADIUS)
new exam: 2.3, 4.1

## Complaint

"The Wi-Fi by the window is wonderful since this morning! My laptop joined by itself, much faster than before. Did you put up a new access point?" Nobody did.

## Your job

The lab has no radio. Its programs `survey` and `join` do what a laptop does, and tell you what happens. The login itself is real.

1. Go to Ana's laptop, in this window. The line will then start with `laptop:~#`: `./lab.sh shell laptop`
2. See which networks are in reach. The strongest is at the top, and the closer to 0, the stronger it is: `survey`
3. See which access points belong to the shop. Two of the networks have its name, because anybody can choose a name. But each access point also has a number, the **BSSID**. The shop's are in `access-points.txt`, and `cat` shows it: `cat access-points.txt`
4. See which of the two Ana's laptop takes. Her settings are in `ana.conf`, and `join` joins the Wi-Fi with them: `join ana.conf`
5. Look at what that means for Ana. In this lab you may look on the attacker's machine, `twin`. It has a **RADIUS server** of its own, the kind that checks logins, with the log `/var/log/radius/radius.log`. `ssh` can run one command there, if you put it after the machine's name, and `tail` shows the end of a file. Look between the square brackets: `ssh twin tail /var/log/radius/radius.log`
6. Open Ana's settings, `ana.conf`, with `nano`. A real RADIUS server can prove who it is, with a certificate. Her laptop never asked for one: `nano ana.conf`
7. Put the line below in place of the one that starts with `#`. It says which authority must have signed the certificate: only the shop's own. Ctrl+O and Enter saves, and Ctrl+X leaves: `ca_cert="/root/shop-ca.pem"`
8. Join again, as in task 4. The laptop must stop at the false one, and then take the real one: `join ana.conf`
9. Which BSSID is the false one? Type `exit`, so you are back on your own computer. Then give it, in place of BSSID: `./lab.sh check BSSID`

## Hints

1. Task 4: The laptop only looks at the name, and takes the strongest signal.
2. Task 5: After `Login OK` come the account and its password, with a `/` between them.
3. Task 8: Does it say that a certificate isn't there? Then compare the name in `ana.conf` with this one: `ls /root/*.pem`
4. Task 9: It is the one with the shop's name in task 2 that isn't on the list of task 3. You can copy it from there.

## Afterwards

The second network was an **evil twin**: a false access point with the shop's name and a stronger signal. Laptops join a name that they know by themselves. Ana's laptop then gave her password to the attacker's RADIUS server, because it never checked who that was.

Now the laptop checks the certificate **before** it sends the password. The false network is still there, but it gets nothing.

**In a real job:** Ana's password is known now, so change it at once. Set the certificate on all laptops from one place, because people click a warning away. If a well-known authority signs your certificate, also set the server's name, or anybody with a certificate of that authority is good enough. Then look for the false access point: walk to where its signal is strongest.

**On the exam:** the same name (**SSID**) with another **BSSID** and a stronger signal is an **evil twin**. A **rogue access point** is any one that nobody approved, also if it means no harm. **PEAP** and **EAP-TTLS** need a certificate only on the server, and a password inside the tunnel. **EAP-TLS** needs one on both sides. It is the safest, because then there is no password to steal.

## Ways

### Compare the lists by eye

With only a few networks in reach.

- On **laptop**, see what is there: `survey`
- See which are the shop's: `cat access-points.txt`
- Then let Ana's laptop check the certificate: `nano ana.conf`

### Let the computer compare

In a building with a hundred access points. `grep CornerShop` keeps the shop's name, and `grep -v -f` leaves out every line with something from the file after it. Here `cut` makes that list, from the first 17 letters of each line.

- On **laptop**, show only the false ones: `cut -c 1-17 access-points.txt | grep : > ours.txt; survey | grep CornerShop | grep -v -f ours.txt`
- Then let Ana's laptop check the certificate. `sed` replaces the line without opening the file: `sed -i 's|^.*# ca_cert.*|ca_cert="/root/shop-ca.pem"|' ana.conf`
- See if it works: `join ana.conf`
