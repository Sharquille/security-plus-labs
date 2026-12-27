answer=""
on server "sed -i 's/FROM orders WHERE number = ?\", (number,))/FROM orders WHERE number = ? AND person = ?\", (number, person))/' /srv/shop/shop.py && restart-shop" >/dev/null
