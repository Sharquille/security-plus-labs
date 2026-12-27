# One of the two is enough here, because there is a space where the comma should be.
answer=""
on server 'printf "Match User ana\nPasswordAuthentication yes\nAuthenticationMethods publickey password\n" >/etc/ssh/sshd_config.d/ana.conf && sshd -t && pkill -HUP -o sshd'
sleep 1
