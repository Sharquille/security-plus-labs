answer=""
on laptop 'cat keys/ana.pub | ssh server "mkdir -p -m 700 /home/ana/.ssh && cat >>/home/ana/.ssh/authorized_keys && chown -R ana:ana /home/ana/.ssh"'
on server 'printf "PasswordAuthentication no\nKbdInteractiveAuthentication no\n" >/etc/ssh/sshd_config.d/keys-only.conf && sshd -t && pkill -HUP -o sshd'
sleep 1
