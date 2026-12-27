odd=web$(($(head -c 1 /dev/urandom | od -An -tu1) % 3 + 1))
echo "$odd" >.answer
on "$odd" 'sed -i "/server_tokens/d" /etc/nginx/nginx.conf && nginx -s reload'
on admin 'cat >check.sh <<"END"
#!/bin/sh
# Shows the servers whose settings differ from the baseline.
cd "$(dirname "$0")"
for server in web1 web2 web3; do
	# compare here
done
END
chmod +x check.sh'
