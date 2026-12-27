answer=$(on analyst 'when() { date -u -d "$1" +%s; }
	thief=$(grep upload logs/web.log | cut -d " " -f 1)
	attack=$(when "2026-12-27 $(grep upload logs/web.log | sed "s/.*2026:\([0-9:]*\).*/\1/")")
	signin=$(when "$(grep "$thief" logs/signin.log | cut -c1-19)")
	echo $(((signin + 5 * 3600 - attack) / 60))')
