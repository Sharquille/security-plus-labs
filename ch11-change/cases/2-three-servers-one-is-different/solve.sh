answer=""
on admin 'sed -i "s#.*compare here#\tssh \$server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || echo \$server#" check.sh
	for server in $(./check.sh); do scp -q baseline/nginx.conf $server:/etc/nginx/nginx.conf && ssh $server nginx -s reload; done'
sleep 1
