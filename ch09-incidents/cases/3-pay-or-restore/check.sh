want "The attacker's key no longer opens the server" on server '! grep "^[^#]*ssh-" /root/.ssh/authorized_keys | grep -vF "$(cut -d " " -f 2 /root/.ssh/id_ed25519.pub)"'
want "You can still manage the server" on analyst 'ssh -o BatchMode=yes server true'
want "The files are back, from the newest good backup" on server "cd /srv/shop && cat orders.csv customers.csv prices.csv | sha256sum | grep $(cat .answer)"
want "No locked files or notes are left" on server 'test "$(ls /srv/shop | wc -l)" = 3'
