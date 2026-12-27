# Puts the services in their first state, however often it runs.
nginx -s stop 2>/dev/null
pkill nc 2>/dev/null
while pidof nginx >/dev/null; do sleep 0.1; done
case $(hostname) in
web) nginx ;;
office) nc -lk -p 5432 -e echo "database" >/dev/null 2>&1 & ;; # stands for the shop's database
esac
