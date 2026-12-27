odd=$(cat .answer)
other=$([ "$odd" = web2 ] && echo web3 || echo web2)
for server in web1 web2 web3; do on $server '[ ! -f /tmp/keep ] || mv /tmp/keep /etc/nginx/nginx.conf'; done # if an earlier check was cut off
want "All three servers have the agreed settings" on admin 'for server in web1 web2 web3; do ssh $server cat /etc/nginx/nginx.conf | cmp -s - baseline/nginx.conf || exit 1; done'
want "$odd really uses them" on admin "curl -fsSI http://$odd | grep -ix 'server: nginx.\?'"
want "The script shows nothing when all is well" on admin 'test -z "$(./check.sh 2>&1)"'
on "$other" 'cp /etc/nginx/nginx.conf /tmp/keep && echo "# a change by hand" >>/etc/nginx/nginx.conf'
want "It finds a server that somebody changes later" on admin "test \"\$(./check.sh 2>/dev/null)\" = $other"
on "$other" 'mv /tmp/keep /etc/nginx/nginx.conf'
