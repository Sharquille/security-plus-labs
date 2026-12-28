on twin ': >/var/log/radius/radius.log'
on laptop "sed '/^[[:space:]]*bssid=/d' ana.conf >/tmp/anywhere.conf"
want "The false access point" test "$(echo "$answer" | tr 'A-F' 'a-f')" = "$(cat .answer)"
want "Ana's laptop joins the shop's own access point" on laptop 'join ana.conf | grep -B 1 "with the account ana" | grep 02:08:30:00:00:20'
want "It never gives her password to a false one" on laptop 'join /tmp/anywhere.conf >/dev/null; ! ssh twin cat /var/log/radius/radius.log | grep -q "Login OK"'
