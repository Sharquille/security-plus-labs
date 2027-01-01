on web1 'mkdir -p /opt/tools /root/vendor
	for name in checkout labels report; do printf "#!/bin/sh\n# %s, version 1\necho \"%s works.\"\n" $name $name >/opt/tools/$name; done
	(cd /opt/tools && sha256sum * >/etc/allowed.sha256)
	for name in report checkout; do sed "s/version 1/version 2, $(head -c 8 /dev/urandom | od -An -tx1 | tr -d " ")/" /opt/tools/$name >/root/vendor/$name; cp /root/vendor/$name /opt/tools/$name; done
	cp /opt/tools/labels /root/vendor/labels
	(cd /root/vendor && sha256sum checkout labels report >fingerprints.txt)
	echo "echo \"A copy of the report would now go to a stranger.\" >/dev/null # not from the vendor" >>/opt/tools/report
	cat >/usr/local/bin/run-allowed <<"END"
#!/bin/sh
# Starts a program from /opt/tools, but only if its fingerprint is on the list.
now=$(sha256sum "/opt/tools/$1" | cut -d " " -f 1)
grep -q "^$now " /etc/allowed.sha256 || { echo "$1: not on the list, so it does not start." >&2; exit 1; }
exec sh "/opt/tools/$1"
END
	chmod +x /usr/local/bin/run-allowed; sha256sum /opt/tools/report | cut -c1-64' >.answer
