#!/usr/bin/env python3
"""win '<PowerShell>' runs that in Windows, as the system itself, and gives back what it says.

win --qemu '<command>' [json] asks QEMU, which runs Windows. win --press key-key ... types keys.
Both need no password: Windows and QEMU each listen on a socket that only this machine has.
"""
import base64, fcntl, json, socket, sys, time, uuid


def talk(path, name, words=None, wait=60):
    with open(path + ".lock", "w") as turn, socket.socket(socket.AF_UNIX) as line:
        fcntl.flock(turn, fcntl.LOCK_EX)  # each socket has room for one at a time
        line.settimeout(wait)
        line.connect(path)
        lines = line.makefile("rw")
        ask = lambda name, words: (lines.write(json.dumps({"execute": name, "arguments": words or {}}) + "\n"), lines.flush())
        if "qemu" in path:
            lines.readline()
            ask("qmp_capabilities", None)
            lines.readline()
        ask(name, words)
        while True:
            said = json.loads(lines.readline() or "{}")
            if "error" in said: raise SystemExit(said["error"]["desc"])
            if "return" in said: return said["return"]
            if not said: raise SystemExit("Windows doesn't answer.")


def windows(script, wait=600):
    ask = lambda name, words: talk("/run/agent.sock", name, words)
    text = "$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'; [Console]::OutputEncoding = [Text.Encoding]::UTF8\r\n" + script
    file = rf"C:\Windows\Temp\lab-{uuid.uuid4().hex}.ps1"  # a command itself can't be this long
    handle = ask("guest-file-open", {"path": file, "mode": "wb"})
    ask("guest-file-write", {"handle": handle, "buf-b64": base64.b64encode(text.encode("utf-8-sig")).decode()})
    ask("guest-file-close", {"handle": handle})
    pid = ask("guest-exec", {"path": "powershell.exe", "arg": ["-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass", "-Command", f"try {{ & '{file}' }} finally {{ Remove-Item '{file}' }}"], "capture-output": True})["pid"]
    end = time.time() + wait
    while not (said := ask("guest-exec-status", {"pid": pid}))["exited"]:
        if time.time() > end:
            raise SystemExit("Windows takes too long.")
        time.sleep(0.1)
    for to, name in (sys.stdout, "out-data"), (sys.stderr, "err-data"):
        to.write(base64.b64decode(said.get(name, "")).decode(errors="replace").replace("\r\n", "\n"))
    return said.get("exitcode", 1)


if __name__ == "__main__":
    what, *more = sys.argv[1:] or ["--help"]
    if what == "--qemu": print(json.dumps(talk("/run/qemu.sock", more[0], json.loads(more[1]) if more[1:] else None)))
    elif what == "--agent": print(json.dumps(talk("/run/agent.sock", more[0], json.loads(more[1]) if more[1:] else None, 5)))
    elif what == "--press":
        for keys in more:
            talk("/run/qemu.sock", "send-key", {"keys": [{"type": "qcode", "data": key} for key in keys.split("-")]})
            time.sleep(0.15)
    elif what == "--help": print(__doc__)
    else: sys.exit(windows(what))
