answer=""
on shop 'openssl req -new -key /etc/nginx/shop.key -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -out shop.csr && scp -q shop.csr ca:'
on ca 'openssl ca -batch -config ca.cnf -in shop.csr -out shop.crt 2>/dev/null && scp -q shop.crt shop:/etc/nginx/shop.crt'
on shop 'nginx -s reload'
sleep 1
