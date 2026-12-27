on server 'printf "listen=YES\nanonymous_enable=NO\nlocal_enable=YES\nseccomp_sandbox=NO\nbackground=YES\n" >/etc/vsftpd/vsftpd.conf
	vsftpd /etc/vsftpd/vsftpd.conf; telnetd -l /bin/login'
sleep 1
