want "The attack no longer shows any card" on visitor 'curl -s http://server/ | grep "Corner Shop" && ! curl -s -G http://server/search --data-urlencode "q=x'"'"' UNION SELECT name, card FROM customers --" | grep 4000'
want "Another form of the attack doesn't either" on visitor '! curl -s -G http://server/search --data-urlencode "q=%'"'"' union/**/select card,name from customers where '"'"'1'"'"' like '"'"'1" | grep 4000'
want "Customers still find tea" on visitor 'curl -fsS "http://server/search?q=tea" | grep "Green tea"'
want "And O'Brien's biscuits" on visitor 'curl -fsS -G http://server/search --data-urlencode "q=O'"'"'Brien" | grep biscuits'
