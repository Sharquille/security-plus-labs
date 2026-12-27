answer=""
on server "cat >/tmp/repair.py <<'END'
old = open('/srv/shop/shop.py').read()
line = [l for l in old.split('\n') if 'FROM products' in l and 'return' in l][0]
open('/srv/shop/shop.py', 'w').write(old.replace(line, '    return db.execute(\"SELECT name, price FROM products WHERE name LIKE ?\", (\"%\" + words + \"%\",)).fetchall()'))
END
python3 /tmp/repair.py && rm /tmp/repair.py && restart-shop" >/dev/null
