on ap "sed -i -e '/^wpa_passphrase/d' -e 's/^wpa_key_mgmt=.*/wpa_key_mgmt=WPA-EAP-SHA256/' -e '/8021x\|auth_server/s/^#//' -e 's/copper-kettle-7/silver-ladder-4/' /etc/hostapd.conf && restart-wifi"
on radius "sed -i 's/10.8.30.20/10.8.30.21/' /etc/raddb/clients.conf && restart-radius && : >/var/log/radius/radius.log"
