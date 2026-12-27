answer=""
on server 'sed -i /quick-support/d .ssh/authorized_keys; rm /srv/shop/*
	for file in $(ls -r /backup/*); do tar -tzf $file | grep -q locked || { tar -xzf $file -C /srv/shop; break; }; done'
