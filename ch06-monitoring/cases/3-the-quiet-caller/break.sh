on sensor 'awk -v seed="$(head -c 4 /dev/urandom | od -An -tu4)" "BEGIN {
	srand(seed)
	bad = int(rand() * 9) + 61; if (bad == 64) bad = 71; print \"10.6.0.\" bad >\"/tmp/bad\"
	c2 = \"198.51.100.\" int(rand() * 200 + 20)
	for (t = int(rand() * 300); t < 28800; t += 300) row(t + int(rand() * 3) - 1, \"10.6.0.\" bad, c2, 400 + int(rand() * 40))
	for (n = 1; n <= 3; n++) { from = \"10.6.0.\" (n == 1 ? 64 : 71 + n); for (i = 0; i < 88 + n * 7; i++) row(rand() * 28800, from, \"192.0.2.\" n * 10, 900 + int(rand() * 90000)) }
	for (i = 0; i < 260; i++) row(rand() * 28800, \"10.6.0.\" int(rand() * 20 + 60), \"192.0.2.\" int(rand() * 60 + 100), 500 + int(rand() * 200000))
	for (i = 0; i < 9; i++) row(3600 + i * 420 + rand() * 200, \"10.6.0.52\", \"192.0.2.5\", 1000000000 + int(rand() * 50000000))
}
function row(t, from, to, sent) { if (t < 0) t = 0; printf \"%02d:%02d:%02d,%s,%s,%d\\n\", t / 3600, t % 3600 / 60, t % 60, from, to, sent }" | sort >/tmp/rows
	{ echo "time,from,to,bytes sent"; cat /tmp/rows; } >flows.csv; cat /tmp/bad; rm /tmp/bad /tmp/rows' >.answer
