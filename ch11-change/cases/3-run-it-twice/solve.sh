answer=""
on admin 'sed -i "s#ssh \$server .*#ssh \$server \"id \$person >/dev/null 2>\&1 || adduser -D \$person\"#" add-people.sh && ./add-people.sh' >/dev/null
