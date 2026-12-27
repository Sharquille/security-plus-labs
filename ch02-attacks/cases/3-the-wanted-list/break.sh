on pc 'mkdir -p downloads quarantine
	random() { head -c 32 /dev/urandom | sha256sum | cut -c1-64; }
	names="menu-winter.pdf printer-setup.sh photo-0412.jpg staff-rota.xlsx tea-prices.csv zoom-help.txt logo-new.svg holiday-form.docx"
	for name in $names; do echo "Only made-up text for the lab: $(random)" >downloads/$name; done
	bad=$(echo $names | tr " " "\n" | shuf -n 1)
	sha256sum <downloads/$bad | cut -c1-64 >/tmp/bad
	{ cat /tmp/bad; random; random; } | sort >fingerprints.txt
	{ echo "Wanted files, from the security team"; echo; paste -d " " fingerprints.txt - <<END
password-viewer.exe
free-invoice-maker.exe
update-helper.scr
END
	} >wanted.txt'
on pc 'cat /tmp/bad; rm /tmp/bad' >.answer
