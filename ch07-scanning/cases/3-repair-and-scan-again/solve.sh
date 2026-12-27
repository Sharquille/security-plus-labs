answer=""
on shop "sed -i 's/TLSv1 TLSv1.1 //' /etc/nginx/nginx.conf && nginx -t 2>/dev/null && nginx -s reload"
sleep 1
