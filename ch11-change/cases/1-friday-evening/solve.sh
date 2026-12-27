answer=""
on web1 'cd /etc/nginx && git revert --no-edit "$(git log --format=%h --grep="^Quick change")" >/dev/null && nginx -t 2>/dev/null && nginx -s reload'
sleep 1
