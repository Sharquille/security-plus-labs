order=$(printf 'north\nsouth\nwest\n' | shuf | tr '\n' ' ')
set -- $order
echo "$1" >.answer
on client "mkdir updates; cd updates; openssl genrsa -out /tmp/vendor.key 2048 2>/dev/null; openssl rsa -in /tmp/vendor.key -pubout -out ../vendor.pub 2>/dev/null
	head -c 20000 /dev/urandom >/tmp/update.bin
	for site in north south west; do mkdir \$site; cp /tmp/update.bin \$site; (cd \$site; sha256sum update.bin >SHA256SUMS; openssl dgst -sha256 -sign /tmp/vendor.key -out SHA256SUMS.sig SHA256SUMS); done
	echo extra >>$1/update.bin; (cd $1; sha256sum update.bin >SHA256SUMS)
	head -c 15000 /tmp/update.bin >$2/update.bin
	rm /tmp/vendor.key /tmp/update.bin"
