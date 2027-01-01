on scanner 'cat >rule.txt <<END
What we repair first
1. Weaknesses that attackers use now, on machines that the internet can reach.
2. Among those, the one with the highest score.
3. Everything else goes into the normal monthly round.
END
	things="Old_web_server Weak_password Old_mail_program Missing_update Open_file_share Old_database Debug_page Old_TLS_version"
	awk -v seed="$(head -c 4 /dev/urandom | od -An -tu4)" -v things="$things" "BEGIN {
		srand(seed); n = split(things, thing, \" \")
		for (i = 1; i <= 100; i++) id[i] = i + 100
		for (i = 100; i > 1; i--) { j = int(rand() * i) + 1; t = id[i]; id[i] = id[j]; id[j] = t }
		for (i = 1; i <= 40; i++) {
			points = 3 + int(rand() * 60) / 10; used = \"no\"; from = rand() < 0.4 ? \"internet\" : \"inside\"
			if (i <= 2) { points = i == 1 ? 9.9 : 9.8; from = \"test_room\" }
			else if (i == 3) { points = 9.4; used = \"yes\"; from = \"inside\" }
			else if (i == 4) { points = 9.6; from = \"internet\" }
			else if (i == 5) { points = 8.1 + int(rand() * 6) / 10; used = \"yes\"; from = \"internet\"; print \"LAB-\" id[i] >\"/tmp/first\" }
			else if (i <= 8) { points = 5 + int(rand() * 25) / 10; used = \"yes\"; from = \"internet\" }
			what = thing[int(rand() * n) + 1]; gsub(/_/, \" \", what); sub(/_/, \" \", from)
			printf \"LAB-%d,machine %d,%s,%.1f,%s,%s\n\", id[i], int(rand() * 30) + 1, what, points, used, from
		}
	}" | sort >/tmp/rows
	{ echo "number,machine,finding,score,used by attackers now,who can reach it"; cat /tmp/rows; } >findings.csv; rm /tmp/rows'
on scanner 'cat /tmp/first; rm /tmp/first' >.answer
