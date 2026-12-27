answer=""
on server 'echo "%support ALL=(root) NOPASSWD: /usr/local/bin/restart-shop" >/etc/sudoers.d/support && visudo -c && chmod g-w /usr/local/bin/restart-shop' >/dev/null
