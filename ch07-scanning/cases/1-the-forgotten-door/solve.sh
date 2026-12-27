read -r port machine <.answer
answer=$(on scanner "nmap -p- $machine | sed -n 's#^\([0-9]*\)/tcp *open.*#\1#p' | grep -v '^22\$'")
on "$machine" 'pkill -f "[o]ld-sync [0-9]"; rm /opt/old-sync'
sleep 1
