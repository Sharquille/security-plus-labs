number=$(head -c 2 /dev/urandom | od -An -tu2)
pc=$((number % 4 + 1)) next=$(((number % 4 + 1) % 4 + 1)) minute=$((number % 30 + 10)) thief=203.0.113.$((number % 90 + 20))
set -- ana ben eva mia
shift $((number / 4 % 4))
account=$1
echo "$account" >.answer
# Six computers, a week of ordinary work, and one night: 28 December 2026. All times are UTC.
on analyst "mkdir -p windows; cd windows
printf '%s\n' '10.9.0.20 FILES' '10.9.0.31 OFFICE-1' '10.9.0.32 OFFICE-2' '10.9.0.33 OFFICE-3' '10.9.0.34 OFFICE-4' '10.9.0.35 OFFICE-5' '10.9.0.40 BACKUP' >computers.txt
add() { echo \"2026-12-\$2Z,\$3,\$4,\$5,\$6,\$7\" >>\$1.csv; } # computer, time, event, account, type, address, service
for day in 21 22 23 24 28; do
	for c in FILES OFFICE-1 OFFICE-2 OFFICE-3 OFFICE-4 OFFICE-5; do add \$c \${day}T01:00:0\$((day % 7)) 4624 backup-svc 3 10.9.0.40 ''; done
	n=0
	for who in ana ben eva mia tom; do
		n=\$((n + 1))
		add OFFICE-\$n \${day}T08:0\$n:1\$((day % 9)) 4624 \$who 2 - ''
		add FILES \${day}T08:1\$n:4\$((day % 8)) 4624 \$who 3 10.9.0.3\$n ''
		add OFFICE-\$n \${day}T13:0\$n:2\$((day % 7)) 4624 \$who 7 - ''
	done
	add OFFICE-\$((day % 4 + 1)) \${day}T10:20:05 4624 tom-admin 10 10.9.0.35 ''
	add OFFICE-\$((day % 3 + 1)) \${day}T08:00:3\$((day % 6)) 4625 \$(echo ana ben eva | cut -d ' ' -f \$((day % 3 + 1))) 2 - ''
done
add FILES 21T10:14:31 4624 tom-admin 10 10.9.0.35 ''
add FILES 21T10:16:02 7045 tom-admin '' '' PrinterSupport
second=10
for who in administrator admin $account $account $account $account $account $account; do
	add OFFICE-$pc 28T02:$minute:\$second 4625 \$who 3 $thief ''; second=\$((second + 5))
done
add OFFICE-$pc 28T02:$minute:52 4624 $account 10 $thief ''
add OFFICE-$next 28T03:$minute:07 4624 backup-svc 3 10.9.0.3$pc ''
add OFFICE-$next 28T03:$minute:09 7045 backup-svc '' '' PSEXESVC
add FILES 28T03:$((minute + 11)):41 4624 backup-svc 3 10.9.0.3$pc ''
add FILES 28T03:$((minute + 11)):43 7045 backup-svc '' '' PSEXESVC
for file in *.csv; do
	sort -o \$file \$file
	sed -i '1i time,event,account,type,address,service' \$file
done"
