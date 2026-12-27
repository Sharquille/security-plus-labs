number=$(head -c 2 /dev/urandom | od -An -tu2)
minutes=$((number % 41 + 12)) thief=203.0.113.$((number % 90 + 20))
echo "$minutes" >.answer
# The attack is at 02:14:07 UTC on 27 December 2026.
on analyst "mkdir -p logs; attack=1798337647
web() { date -u -d @\$1 \"+\$2 - - [%d/Dec/%Y:%H:%M:%S +0000] \\\"\$3\\\" 200\"; }
signin() { TZ=EST5 date -d @\$1 \"+%Y-%m-%d %H:%M:%S -0500 \$2\"; }
fire() { date -u -d @\$1 \"+%Y-%m-%dT%H:%M:%SZ \$2\"; }
for n in 1 2 3 4 5 6 7 8 9; do
	web \$((attack - 4000 + n * 400)) 198.51.100.\$((n * 11)) 'GET /prices HTTP/1.1'
	[ \$n != 9 ] || web \$attack $thief 'POST /upload HTTP/1.1'
done >logs/web.log
for n in 1 2 3; do web \$((attack + n * 700)) 198.51.100.\$((n * 13)) 'GET /news HTTP/1.1'; done >>logs/web.log
{ signin \$((attack - 30000)) 'ana signed in from 10.9.0.31'
signin \$((attack - 21000)) 'ben signed in from 10.9.0.32'
signin \$((attack + $minutes * 60)) 'webadmin signed in from $thief'
signin \$((attack + 25000)) 'ana signed in from 10.9.0.31'; } >logs/signin.log
{ fire \$((attack - 9000)) 'allowed 10.9.0.20 to 198.51.100.40, 2 MB'
fire \$((attack - 1000)) 'allowed 10.9.0.20 to 198.51.100.40, 1 MB'
fire \$((attack + $minutes * 60 + 1500)) 'allowed 10.9.0.20 to $thief, 412 MB'
fire \$((attack + 9000)) 'allowed 10.9.0.20 to 198.51.100.40, 2 MB'; } >logs/firewall.log"
