want "The shared password no longer opens the Wi-Fi" on laptop '! join shared.conf'
want "Ana gets in with her own account" on laptop 'join ana.conf | grep "with the account ana"'
want "Mia's closed account is refused" on laptop 'join mia.conf | grep "refused the account mia"'
want "It is still WPA3" on ap 'grep -qx wpa_key_mgmt=WPA-EAP-SHA256 /run/wifi.conf && grep -qx ieee80211w=2 /run/wifi.conf'
