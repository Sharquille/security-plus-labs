# Puts the services in their first state, however often it runs.
mkdir -p /srv/files/public /srv/files/private
echo "The shop's logo" >/srv/files/public/logo.txt
echo "ana, 5 Hill Street, 4000 0000 0000 0002" >/srv/files/private/customers.csv
cat >/srv/policy.json <<'END'
{
  "Statement": [
    {
      "Sid": "Everyone sees the logo",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::shop-files/public/*"
    },
    {
      "Sid": "Finance reads the customer list",
      "Effect": "Allow",
      "Principal": "finance",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::shop-files/private/*"
    }
  ]
}
END
pkill -f [s]torage.py 2>/dev/null
python3 /srv/storage.py >/dev/null 2>&1 &
for n in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do nc -z 127.0.0.1 80 && break; sleep 0.2; done
