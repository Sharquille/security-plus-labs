answer=""
on ca 'openssl ca -config ca.cnf -revoke issued/shop.crt -crl_reason keyCompromise 2>/dev/null && openssl ca -config ca.cnf -gencrl -out ca.crl 2>/dev/null && scp -q ca.crl client:'
on shop 'openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout /etc/nginx/shop.key -out shop.csr 2>/dev/null && scp -q shop.csr ca:'
on ca 'openssl ca -batch -config ca.cnf -in shop.csr -out shop.crt 2>/dev/null && scp -q shop.crt shop:/etc/nginx/shop.crt'
on shop 'nginx -s reload'
sleep 1
