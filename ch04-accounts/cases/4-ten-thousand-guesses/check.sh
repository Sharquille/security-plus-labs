want "Ana gets in with her key" on laptop 'ssh -i keys/ana -o BatchMode=yes ana@server true'
want "The server no longer accepts any password" on laptop 'ssh -o PreferredAuthentications=none -o LogLevel=INFO ana@server 2>&1 | grep "(publickey)"'
want "The private key stayed on the laptop" on server '! grep -rl "PRIVATE KEY" /home /tmp'
want "Ben can still work" on laptop 'ssh -i keys/ben -o BatchMode=yes ben@server true'
