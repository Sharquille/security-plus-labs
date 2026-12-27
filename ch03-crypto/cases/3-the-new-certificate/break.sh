on ca 'openssl req -new -key shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop-new" -out /tmp/new.csr && openssl ca -batch -config ca.cnf -in /tmp/new.csr -out /tmp/new.crt 2>/dev/null && scp -q /tmp/new.crt shop:/etc/nginx/shop.crt && rm /tmp/new.*'
on shop 'nginx -s reload'
sleep 1 # nginx needs a moment to load it
