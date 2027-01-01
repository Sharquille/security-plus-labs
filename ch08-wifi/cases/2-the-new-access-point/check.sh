on laptop "sed 's/blue-teapot-19/wrong-password/' ana.conf >/tmp/wrong.conf"
want "Ana gets in with her account" on laptop 'join ana.conf | grep "with the account ana"'
want "A wrong password is still refused" on laptop 'join /tmp/wrong.conf | grep "refused the account ana"'
want "The shared secret isn't the one of the broken access point" on ap '! grep -q copper-kettle-7 /run/wifi.conf'
want "No other machine may ask the RADIUS server" on laptop 'ssh twin "eapol_test -c /dev/stdin -a 10.8.30.10 -s silver-ladder-4 -t 2" <ana.conf | grep -x FAILURE'
