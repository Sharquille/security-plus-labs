answer=""
on server 'pkill vsftpd; pkill telnetd; apk del -q vsftpd busybox-extras' 2>/dev/null
