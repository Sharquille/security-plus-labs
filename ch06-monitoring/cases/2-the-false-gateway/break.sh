false=02:5e:$(head -c 4 /dev/urandom | od -An -tx1 | tr -s ' ' : | sed 's/^://' | tr -d '\n' | cut -c1-11)
echo "$false" >.answer
# A recording is a header, and then each packet with its own small header. All of it in hex.
on sensor "false=$(echo "$false" | tr -d :)"'
real=0242c0a80601 start=1798452000 all=ffffffffffff none=000000000000
le() { printf "%08x" "$1" | sed "s/\(..\)\(..\)\(..\)\(..\)/\4\3\2\1/"; }
ip() { printf "0a0600%02x" "$1"; }
mac() { printf "0242c0a806%02x" "$1"; }
packet() { le $((start + $1)); le $(($1 * 7919 % 900000)); le 42; le 42; echo "$2"; }
asks() { packet $1 "$all$(mac $2)0806000108000604""0001$(mac $2)$(ip $2)$none$(ip $3)"; }
says() { packet $1 "$2$3""0806000108000604""0002$3$(ip $4)$2$(ip $5)"; }
{
	echo d4c3b2a1020004000000000000000000ffff000001000000
	for t in 0 20 40 60 80 100 120 140 160 180; do
		who=$((t / 20 + 50))
		asks $t $who 1; says $((t + 1)) $(mac $who) $real 1 $who
		asks $((t + 5)) $who $((who + 1)); says $((t + 6)) $(mac $who) $(mac $((who + 1))) $((who + 1)) $who
		[ $t -lt 80 ] || for n in 8 11 14 17; do says $((t + n)) $(mac $((who - n % 4))) $false 1 $((who - n % 4)); done
	done
} | tr -d "\n" | xxd -r -p >arp.pcap'
