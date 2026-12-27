want "The trainee's account can't read the password" on server "! su trainee -c 'cat /etc/shop.conf' && test -s /etc/shop.conf"
want "No readable copy is left anywhere" on server "test -z \"\$(su trainee -c 'grep -rls \"^password = \" /etc /var /srv /tmp /home /opt /usr/local')\""
want "The website still works" on visitor 'curl -fsS http://server/search?q=tea'
want "The website can read the file, but not start it" on server "su shop -s /bin/sh -c 'test -r /etc/shop.conf && test ! -x /etc/shop.conf'"
