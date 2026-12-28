# The laptop now only takes this number. But a number is as easy to copy as a name.
on laptop "sed -i 's|^.*# ca_cert.*|bssid=02:08:30:00:00:20|' ana.conf"
answer=$(cat .answer)
