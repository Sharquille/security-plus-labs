on shop 'openssl x509 -in /etc/nginx/shop.crt -noout -serial | cut -d= -f2' >.answer
on shop 'openssl pkey -in /etc/nginx/shop.key -pubout | sha256sum' >>.answer
