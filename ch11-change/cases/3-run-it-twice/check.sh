for server in web1 web2 web3; do
	want "Everybody has an account on $server" on $server 'for person in ana ben carl eva; do id $person || exit 1; done'
done
want "Ana's work is still there" on web2 'test -s /home/ana/notes.txt'
want "The script can run again without a problem" on admin './add-people.sh && ./add-people.sh | grep Done'
want "It still stops when a server really fails" on admin 'mkdir -p /tmp/broken && printf "#!/bin/sh\nexit 255\n" >/tmp/broken/ssh && chmod +x /tmp/broken/ssh && ! PATH=/tmp/broken:$PATH ./add-people.sh'
