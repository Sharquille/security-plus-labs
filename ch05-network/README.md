# Chapter 5: the network and its walls

After this lab you can read a firewall's rules, put them in the right order, keep a public website away from the office, and close the firewall's own door.

## Start

Open [the page with all the labs](../README.md#start), and choose this one there.

You can also do this lab in the terminal alone. Go to its folder, `ch05-network`, and type:

```bash
./lab.sh case 1
```

That starts case 1 and shows its tasks. For another case, change the number. Type `./lab.sh` alone to see every command.

| Case | You practise | Course section |
| --- | --- | --- |
| 1. Blocked, but still here | The order of firewall rules | 5.4 |
| 2. One machine too far | The screened subnet | 5.1, 5.3, 5.4 |
| 3. Who guards the guard? | Protecting the firewall itself | 5.7, 5.9, 5.10 |

Scanning for open ports (5.8) is in chapter 7, case 1. Signing in to the network, 802.1X, is in [chapter 8's lab on Wi-Fi](../ch08-wifi/README.md). VPN (5.5) has no case, because it needs much more equipment than this small lab.

`./lab.sh read` shows a short text about what the next version of the exam adds to this chapter. It isn't on your exam.

## See it in EVE-NG

You don't need this. It shows the machines and cables on a map.

1. In EVE-NG's main list, choose Import and pick `eve/ch05-network.zip` from this folder.
2. Open the lab. Choose More actions, then Start all nodes.
3. Use the page or the same commands as above. They find the machines in EVE-NG by themselves, and each case starts clean.

To type on a machine in EVE-NG, click it and press Enter once.

## What it needs

Docker 28 or newer, about 40 MB of disk, and never more than 320 MB of memory.

Is Docker on another computer, which you reach with `ssh`? Then type `LAB_SERVER=name ./lab.sh case 1`, with that computer's name. If you leave the name out, and there is no Docker here, the lab tries a server called `eve-ng`.

## What it leaves behind

`./lab.sh stop` deletes the machines, and `./lab.sh remove` deletes the images too. If you forget, the machines stop by themselves after 8 hours. The lab has no connection to your network or the internet.
