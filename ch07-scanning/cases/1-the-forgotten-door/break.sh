number=$(head -c 2 /dev/urandom | od -An -tu2)
port=$((number % 20000 + 30000))
machine=$([ $((number / 7 % 2)) = 0 ] && echo files || echo checkout)
echo "$port $machine" >.answer
on "$machine" "/opt/old-sync $port >/dev/null 2>&1 &"
