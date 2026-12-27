"""The shop's website: small, and with two mistakes in it. Everything in it is made up."""
import sqlite3, sys
from http.cookies import SimpleCookie
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, urlparse

DATABASE = "/srv/shop/shop.db"


def search(db, words):
    # Finds the products that have these words in their name.
    return db.execute("SELECT name, price FROM products WHERE name LIKE '%" + words + "%'").fetchall()


def order(db, number, person):
    # Finds one order. "person" is who is signed in.
    return db.execute("SELECT number, person, what FROM orders WHERE number = ?", (number,)).fetchall()


class Shop(BaseHTTPRequestHandler):
    def do_GET(self):
        url = urlparse(self.path)
        asked = {name: values[0] for name, values in parse_qs(url.query).items()}
        db = sqlite3.connect(DATABASE)
        try:
            open("/etc/shop.conf").close()  # the shop can't work without its password
            if url.path == "/search":
                rows = search(db, asked.get("q", ""))
            elif url.path == "/order":
                cookie = SimpleCookie(self.headers.get("Cookie", "")).get("session")
                person = db.execute("SELECT person FROM sessions WHERE code = ?", (cookie.value if cookie else "",)).fetchone()
                if not person:
                    return self.answer(401, "Sign in first.")
                rows = order(db, asked.get("number", ""), person[0])
            else:
                rows = [("Corner Shop",)]
        except Exception:
            return self.answer(500, "Something went wrong.")
        finally:
            db.close()
        self.answer(200 if rows else 404, "\n".join(" | ".join(map(str, row)) for row in rows) or "Nothing found.")

    def answer(self, code, text):
        self.send_response(code)
        self.end_headers()
        self.wfile.write(text.encode() + b"\n")

    def log_message(self, *words):
        pass


if sys.argv[1:] == ["--new"]:
    with sqlite3.connect(DATABASE) as db:
        db.executescript("""
            CREATE TABLE products (name, price);
            INSERT INTO products VALUES ('Green tea', 4.5), ('Black tea', 4), ('Teapot', 18), ('O''Brien''s biscuits', 3);
            CREATE TABLE customers (name, card);
            INSERT INTO customers VALUES ('ana', '4000 0000 0000 0002'), ('ben', '4000 0000 0000 0010');
            CREATE TABLE sessions (code, person);
            INSERT INTO sessions VALUES ('a7f3', 'ana'), ('b2c9', 'ben');
            CREATE TABLE orders (number, person, what);
            INSERT INTO orders VALUES ('1041', 'ana', '2 Green tea, to 5 Hill Street'), ('1042', 'ben', '1 Teapot, to 9 Lake Road');
        """)
else:
    ThreadingHTTPServer(("", 80), Shop).serve_forever()
