want "The checkout starts" on web1 'run-allowed checkout | grep works'
want "The labels start" on web1 'run-allowed labels | grep works'
want "The report starts, and is the vendor's own" on web1 'run-allowed report | grep works && cmp /opt/tools/report /root/vendor/report'
want "The changed program isn't on the list" on web1 "! grep $(cat .answer) /etc/allowed.sha256"
want "Programs that nobody approved still don't start" on web1 'echo "echo hello" >/opt/tools/new; ! run-allowed new; ended=$?; rm /opt/tools/new; test $ended = 0'
