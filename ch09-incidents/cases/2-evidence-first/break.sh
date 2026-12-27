on server 'mkdir -p /tmp/.cache && cp /usr/bin/nc /tmp/.cache/updater && head -c 16 /dev/urandom >>/tmp/.cache/updater
	sha256sum /tmp/.cache/updater | cut -c1-64' >.answer
on server 'cd /; /tmp/.cache/updater -lk 4444 >/dev/null 2>&1 </dev/null & sleep 0.5; rm -r /tmp/.cache'
