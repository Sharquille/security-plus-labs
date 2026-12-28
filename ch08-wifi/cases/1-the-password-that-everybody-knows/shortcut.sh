# A new shared password keeps Mia out until the next person leaves.
answer=""
on ap "sed -i 's/^wpa_passphrase=.*/wpa_passphrase=new-bread-daily/' /etc/hostapd.conf && restart-wifi"
