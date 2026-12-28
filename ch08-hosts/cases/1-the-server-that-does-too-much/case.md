# The server that does too much

sections: 8.1, 8.3, 8.7
objectives: 4.1 Hardening targets; 2.5 Hardening techniques; 2.2 Open service ports
new exam: 2.4, 4.1

## Complaint

"This is the new server for the shop's website. The person who installed it added a few things that might be useful one day. It works fine. Can it go on the internet tonight?"

## Your job

The server needs its website (port 80) and SSH (port 22). Nothing else.

1. Go to the server, in this window. The line will then start with `server:~#`: `./lab.sh shell server`
2. See which programs wait for visitors, and on which port. `netstat` shows it with `-tlnp`: `t` for TCP, `l` for listening, `n` for plain numbers, and `p` for the program. A line with 127.0.0.11 belongs to Docker, so ignore it: `netstat -tlnp`
3. End the two that nobody needs with `pkill`, one at a time, each by its name, in place of NAME. The name is in the last column, after the `/`: `pkill NAME`
4. See which packages they came from. `apk` manages the packages, and `apk info --who-owns` wants the files of the programs: `/usr/sbin/vsftpd` and `/usr/sbin/telnetd`: `apk info --who-owns /usr/sbin/vsftpd /usr/sbin/telnetd`
5. Remove both packages, so that a restart can't bring them back. `apk del` removes the ones that you name. On Ubuntu that would be `apt`: `apk del vsftpd busybox-extras`
6. Look again at who is waiting, as in task 2. Only 22 and 80 may be left: `netstat -tlnp`
7. Type `exit`. Then see if it worked: `./lab.sh check`

## Hints

1. Task 2: Ports 80 and 22 stay. That leaves 21 and 23. Do you know them? 21 is FTP, and 23 is Telnet. Both send passwords without encryption.
2. Task 6: If 21 or 23 is still there, that program still runs. Go back to task 3.

## Afterwards

Every program that waits for visitors is one more thing to update, to watch, and to be attacked through. Two of the four were there for "one day".

Ending a program lasts until the next restart. Removing it lasts.

**In a real job:** you don't do this by hand for each server. You write down once what a good server looks like, the **secure baseline**, and build every server from it. Free ones exist, such as the CIS Benchmarks.

**On the exam:** removing what isn't needed is **hardening**, and it makes the **attack surface** smaller. FTP becomes SFTP or FTPS. Telnet becomes SSH.

## Ways

### Look, end, remove

When you want to know what each program is before you touch it.

- On **server**, see what listens: `netstat -tlnp`
- End the two that nobody needs: `pkill vsftpd; pkill telnetd`
- Find their packages: `apk info --who-owns /usr/sbin/vsftpd /usr/sbin/telnetd`
- Remove those: `apk del vsftpd busybox-extras`

### Start from the port

When you only know the port number, for example from a scan.

- On **server**, see which programs have ports 21 and 23: `netstat -tlnp | grep -E ':(21|23) '`
- End them by their number, which stands in front of the `/`: `kill $(netstat -tlnp | grep -E ':(21|23) ' | grep -oE '[0-9]+/' | tr -d /)`
- Remove the packages, so they can't come back: `apk del vsftpd busybox-extras`

### Remove first, then end

When something starts the program again as soon as you end it. Without its file, nothing can.

- On **server**, do both in one line: `apk del vsftpd busybox-extras; pkill vsftpd; pkill telnetd`
