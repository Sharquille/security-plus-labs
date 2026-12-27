want "The attacker no longer reaches the website" on attacker '! curl -s -m 2 http://web'
want "Other visitors still do" on visitor 'curl -fsS -m 3 http://web'
want "Everything that no rule allows is still refused" on fw 'iptables -S FORWARD | grep -x -- "-P FORWARD DROP"'
