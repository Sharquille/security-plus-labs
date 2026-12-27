want "Visitors reach the website again" on admin 'curl -fsS http://web1'
want "The security repair is still there" on admin 'curl -sI http://web1 | grep -ix "server: nginx.\?"'
want "So is the room for more visitors" on web1 'grep "worker_connections 128" /etc/nginx/nginx.conf'
want "The history shows the mistake and its repair" on web1 'cd /etc/nginx && git log --format=%s | grep "^Quick change" && test "$(git rev-list --count HEAD)" -ge 5 && git diff --quiet HEAD -- nginx.conf'
