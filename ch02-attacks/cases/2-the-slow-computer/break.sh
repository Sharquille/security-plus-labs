on pc 'mkdir -p /var/tmp/.font-cache && cp /opt/fontd /var/tmp/.font-cache/fontd
	echo "* * * * * pidof fontd >/dev/null || /var/tmp/.font-cache/fontd" >>/etc/crontabs/root
	. /services.sh
	/var/tmp/.font-cache/fontd >/dev/null 2>&1 &'
