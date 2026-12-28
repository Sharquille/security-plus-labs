on ap "sed -i -e '/^wpa_passphrase/d' -e 's/^wpa_key_mgmt=.*/wpa_key_mgmt=WPA-EAP-SHA256/' -e '/8021x\|auth_server/s/^#//' /etc/hostapd.conf && restart-wifi"
twin=02:08:30:$(on ap "hexdump -n 3 -e '3/1 \"%02x \"' /dev/urandom" | awk '{ print $1 ":" $2 ":" $3 }')
echo "$twin" >.answer
on ap 'cat /run/wifi.conf' | sed -e "s/^bssid=.*/bssid=$twin/" -e 's/^channel=.*/channel=11/' -e 's/^auth_server_addr=.*/auth_server_addr=127.0.0.1/' -e 's/^auth_server_shared_secret=.*/auth_server_shared_secret=twin/' |
	docker exec -i "$(box twin)" sh -c 'cat >/run/wifi.conf; echo -41 >/run/signal; restart-radius; : >/var/log/radius/radius.log'
on laptop "sed -i 's|^\(.\)ca_cert=.*|\1# ca_cert is missing|' ana.conf
printf 'The access points of the shop\n02:08:30:00:00:20  upstairs, channel 6\n' >access-points.txt"
