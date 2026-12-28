want "No line in cron's list starts the hidden program" on pc '! grep -q font-cache /etc/crontabs/*'
want "The hidden program isn't running" on pc '! pgrep -f "[f]ont-cache/fontd"'
want "The shop's nightly backup is still planned" on pc 'grep "^0 3 .*backup.sh" /etc/crontabs/root'
