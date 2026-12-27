on admin 'printf "ana\nben\ncarl\neva\n" >people.txt
cat >add-people.sh <<"END"
#!/bin/sh
# Gives everybody in people.txt an account on every web server.
set -e
cd "$(dirname "$0")"
for server in web1 web2 web3; do
	for person in $(cat people.txt); do
		ssh $server "adduser -D $person"
	done
done
echo "Done"
END
chmod +x add-people.sh'
on web1 'for person in ana ben carl eva; do adduser -D $person; done; echo "Work of today" >/home/ana/notes.txt'
on web2 'adduser -D ana; echo "Work of today" >/home/ana/notes.txt'
