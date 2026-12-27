on web1 'cd /etc/nginx && git init -q -b main . && echo "*" >.gitignore && git add -f nginx.conf
	keep() { git add -f nginx.conf; GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
	sed -i "/server_tokens/d" nginx.conf; keep "2026-12-21 10:00" "First version"
	sed -i "s/worker_connections 64/worker_connections 128/" nginx.conf; keep "2026-12-22 11:20" "Room for more visitors, tested on web2"
	sed -i "s/listen 80;/listen 8080;/" nginx.conf; keep "2026-12-25 18:52" "Quick change, will explain on Monday"
	sed -i "s/access_log off;/&\n\tserver_tokens off;/" nginx.conf; keep "2026-12-26 09:15" "Security: stop telling everyone our version"
	nginx -s stop; sleep 0.3; nginx'
