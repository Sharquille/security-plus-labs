on sensor 'awk -v seed="$(head -c 4 /dev/urandom | od -An -tu4)" "BEGIN {
	srand(seed)
	n = split(\"ana ben carl dina eva finn gina hugo ines jack kim liam mia noah olga paul quin rosa sam tina uma vic wendy xena yara zoe\", name, \" \")
	from = \"203.0.113.\" int(rand() * 200 + 20)
	lucky = int(rand() * (n - 6)) + 4; print name[lucky] >\"/tmp/lucky\"
	t = 7200
	for (i = 1; i <= n; i++) {
		t += int(rand() * 200) + 100
		if (i % 4 == 0) line(t - 50, \"accepted\", name[int(rand() * n) + 1], \"10.6.0.\" int(rand() * 90 + 100))
		line(t, i == lucky ? \"accepted\" : \"failed\", name[i], from)
	}
	t = 28800
	for (i = 1; i <= 11; i++) { t += 9; line(t, \"failed\", \"ben\", \"10.6.0.77\") }
	line(t + 30, \"accepted\", \"ben\", \"10.6.0.77\")
	for (i = 1; i <= 8; i++) { t += 60 + int(rand() * 200); line(t, \"accepted\", name[int(rand() * n) + 1], \"10.6.0.\" int(rand() * 90 + 100)) }
}
function line(t, what, who, from) { printf \"2026-12-28 %02d:%02d:%02d %s sign-in for %s from %s\\n\", t / 3600, t % 3600 / 60, t % 60, what, who, from }" >signin.log
	cat /tmp/lucky; rm /tmp/lucky' >.answer
