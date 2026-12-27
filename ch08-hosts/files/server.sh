# Puts the services in their first state, however often it runs.
cat >/usr/local/bin/restart-shop <<'END'
#!/bin/sh
# Starts the website again, with the rights of the account "shop".
pkill -f [s]hop.py
su shop -s /bin/sh -c 'python3 /srv/shop/shop.py >/tmp/shop.log 2>&1 &'
for n in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
	sleep 0.2
	wget -qO /dev/null http://127.0.0.1/ 2>/dev/null && { echo "The website is running."; exit; }
done
echo "The website doesn't start:" >&2
tail -n 5 /tmp/shop.log >&2
exit 1
END
chmod +x /usr/local/bin/restart-shop
restart-shop >/dev/null
