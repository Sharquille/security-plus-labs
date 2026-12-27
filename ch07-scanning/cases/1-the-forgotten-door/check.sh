read -r port machine <.answer
want "The port that isn't on the list" test "$answer" = "$port"
want "That port is closed now" on scanner "nmap -Pn -p $port $machine | grep '^$port/tcp *closed'"
want "The program is gone from $machine" on "$machine" 'test ! -e /opt/old-sync'
want "The website still works" on scanner 'curl -fsS http://shop'
