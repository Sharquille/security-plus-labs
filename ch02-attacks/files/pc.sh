# Puts the services in their first state, however often it runs.
pkill crond 2>/dev/null
crond
