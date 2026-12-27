# Puts the services in their first state, however often it runs. Only the shop has a website.
pkill -f "[o]ld-sync [0-9]" 2>/dev/null
nginx -s stop 2>/dev/null
while pidof nginx >/dev/null; do sleep 0.1; done
[ "$(hostname)" != shop ] || nginx
