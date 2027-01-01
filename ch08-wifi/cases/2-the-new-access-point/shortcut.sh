# Now the RADIUS server answers everybody who knows the secret, and not only the access point.
answer=""
on radius "sed -i -e 's|ipaddr = .*|ipaddr = 0.0.0.0/0|' -e 's/secret = .*/secret = silver-ladder-4/' /etc/raddb/clients.conf && restart-radius"
