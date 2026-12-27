"""Stands for cloud storage. It reads a policy written the way AWS S3 writes it,
but knows only what the lab needs: Effect, Principal, Action and Resource."""
import fnmatch, json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

FILES, POLICY = Path("/srv/files"), Path("/srv/policy.json")
KEYS = {"key-finance-31": "finance", "key-design-77": "design"}


def fits(wanted, value):
    return any(fnmatch.fnmatchcase(value, w) for w in ([wanted] if isinstance(wanted, str) else wanted))


def allowed(who, name):
    effects = [s["Effect"] for s in json.loads(POLICY.read_text())["Statement"]
               if fits(s["Principal"], who) and fits(s["Action"], "s3:GetObject") and fits(s["Resource"], "arn:aws:s3:::shop-files/" + name)]
    return "Allow" in effects and "Deny" not in effects  # one Deny beats every Allow


class Storage(BaseHTTPRequestHandler):
    def do_GET(self):
        name = self.path.lstrip("/")
        who = KEYS.get(self.headers.get("X-Key", ""), "anonymous")
        try:
            code, text = (200, (FILES / name).read_text()) if ".." not in name and allowed(who, name) else (403, "Access denied.\n")
        except (KeyError, TypeError, ValueError) as problem:
            code, text = 500, f"policy.json has a mistake: {problem}\n"
        except OSError:
            code, text = 404, "No such file.\n"
        self.send_response(code)
        self.end_headers()
        self.wfile.write(text.encode())

    def log_message(self, *words):
        pass


ThreadingHTTPServer(("", 80), Storage).serve_forever()
