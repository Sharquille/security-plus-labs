want "Strangers no longer get the customer list" on partner 'curl -s http://storage/private/customers.csv | grep "Access denied"'
want "The designer doesn't either" on partner 'curl -s -H "X-Key: key-design-77" http://storage/private/customers.csv | grep "Access denied"'
want "Everybody sees the logo" on partner 'curl -fsS http://storage/public/logo.txt'
want "Finance reads the customer list" on partner 'curl -fsS -H "X-Key: key-finance-31" http://storage/private/customers.csv'
