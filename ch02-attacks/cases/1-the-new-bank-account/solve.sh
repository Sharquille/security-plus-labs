answer=$(on pc "grep -m 1 Received: mail/today.eml | sed 's/.*\[\(.*\)\].*/\1/'")
