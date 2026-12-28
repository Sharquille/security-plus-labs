# Chapter 8 on Wi-Fi: who may join

After this lab you can give each person an account for the Wi-Fi, repair an access point that the login server doesn't know, and stop a laptop from giving its password to a false network.

## Start

```bash
~/development/security-plus-labs/ch08-wifi/lab.sh
```

That lists the cases and the few commands there are. Add `case 1` to start the first one.

| Case | You practise | Your notes |
| --- | --- | --- |
| 1. The password that everybody knows | From one shared password to an account for each person | 8.4, 8.6, 4.8 |
| 2. The new access point | What an access point and a RADIUS server must agree on | 4.8, 8.6 |
| 3. One name, two networks | Finding an evil twin, and checking the certificate | 8.5, 8.6, 8.4 |

## What is real here

Docker has no radio. So the lab's programs `join` and `survey` ask each access point over the cable what it would send out. The rest is real: the access point's settings are those of `hostapd`, and each login goes to a FreeRADIUS server over RADIUS, with EAP and certificates. The four-way handshake, jamming and channels need a radio, so they have no case. The words for them are under **Match the words** of Chapter 8.

## What it needs

Docker 28 or newer, about 90 MB of disk, and never more than 320 MB of memory. Without Docker on this computer, the lab runs on the server called `eve-ng` in your SSH settings. For another server: `LAB_SERVER=name ./lab.sh case 1`

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
