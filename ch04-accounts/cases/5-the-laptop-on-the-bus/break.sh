on server 'mkdir -p -m 700 /home/ana/.ssh && printf "PasswordAuthentication no\nKbdInteractiveAuthentication no\n" >/etc/ssh/sshd_config.d/keys-only.conf'
on laptop 'cat keys/ana.pub' | docker exec -i "$(box server)" sh -c 'cat >/home/ana/.ssh/authorized_keys && chown -R ana:ana /home/ana/.ssh && pkill -HUP -o sshd'
sleep 1
