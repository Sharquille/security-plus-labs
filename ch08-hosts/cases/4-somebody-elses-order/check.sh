want "Ben no longer sees Ana's order" on visitor 'curl -s http://server/ | grep "Corner Shop" && ! curl -s -b session=b2c9 "http://server/order?number=1041" | grep "Hill Street"'
want "Ana doesn't see Ben's" on visitor '! curl -s -b session=a7f3 "http://server/order?number=1042" | grep "Lake Road"'
want "Ben still sees his own" on visitor 'curl -fsS -b session=b2c9 "http://server/order?number=1042" | grep "Lake Road"'
want "Ana still sees hers" on visitor 'curl -fsS -b session=a7f3 "http://server/order?number=1041" | grep "Hill Street"'
