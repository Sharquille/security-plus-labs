answer=""
on ap "sed -i -e '/^wpa_passphrase/d' -e 's/^wpa_key_mgmt=.*/wpa_key_mgmt=WPA-EAP-SHA256/' -e '/8021x\|auth_server/s/^#//' /etc/hostapd.conf && restart-wifi"
