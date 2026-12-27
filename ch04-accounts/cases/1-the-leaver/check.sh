want "Mia's key no longer opens the server" on laptop '! ssh -i keys/mia -o BatchMode=yes mia@server true && ssh -o BatchMode=yes server true'
want "Mia's account has ended, so no other way in works either" on server 'test "$(getent shadow mia | cut -d: -f8)" -ge 0 && test "$(getent shadow mia | cut -d: -f8)" -lt $(($(date +%s) / 86400))'
want "Her files are still there" on server 'test -s /home/mia/orders.txt'
want "Ben can still work" on laptop 'ssh -i keys/ben -o BatchMode=yes ben@server cat /srv/shop/rota.txt'
