want "Support can still restart the website" on server "su ben -c 'sudo -n /usr/local/bin/restart-shop'"
want "Support can't do anything else as administrator" on server "! su ben -c 'sudo -n cat /etc/shadow' && ! su ben -c 'sudo -n sh -c true' && ! su eva -c 'sudo -n id'"
want "Support can't change what the command does" on server "su ben -c 'test ! -w /usr/local/bin/restart-shop' && su ben -c 'test ! -w /usr/local/bin'"
