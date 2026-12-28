answer=""
on radius "sed -i -e 's/ipaddr = .*/ipaddr = 10.8.30.20/' -e 's/secret = .*/secret = silver-ladder-4/' /etc/raddb/clients.conf && restart-radius"
