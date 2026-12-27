number=$(head -c 2 /dev/urandom | od -An -tu2)
good=$((number % 2 + 24)) # the newest good backup is from the 24th or the 25th
on server "mkdir -p /srv/shop /backup; cd /srv/shop
echo 'number,day,amount' >orders.csv; echo 'name,city' >customers.csv; echo 'ana,Kingston' >>customers.csv; echo 'tea,4.50' >prices.csv
for day in 22 23 24 25 26; do
	if [ \$day = $((good + 1)) ]; then
		for file in *.csv; do head -c 400 /dev/urandom >\$file.locked; rm \$file; done
		echo 'Your files are locked. Pay 2 coins to get them back.' >READ-ME.txt
	elif [ \$day -le $good ]; then
		for n in 1 2 3; do echo \"\$day\$n,2026-12-\$day,\$((n * day)).00\" >>orders.csv; done
	fi
	[ \$day != $good ] || cat orders.csv customers.csv prices.csv | sha256sum | cut -c1-64 >/tmp/good
	tar -czf /backup/2026-12-\$day.tar.gz *
	touch -d \"2026-12-\$day 03:00:00\" /backup/2026-12-\$day.tar.gz
done
ssh-keygen -q -t ed25519 -N '' -C help@quick-support -f /tmp/key; cat /tmp/key.pub >>/root/.ssh/authorized_keys; rm /tmp/key /tmp/key.pub"
on server 'cat /tmp/good; rm /tmp/good' >.answer
