# Only ending the program, as the friend did. Then this runs its line the way cron does,
# to prove that the program really comes back.
answer=""
on pc 'pkill -f "[f]ont-cache/fontd"
	sh -c "$(sed -n "/font-cache/s/^\* \* \* \* \* //p" /etc/crontabs/root)" >/dev/null 2>&1 &
	sleep 1; pidof fontd >/dev/null' || { echo "  WRONG: the program doesn't come back"; wrong_cases=1; }
