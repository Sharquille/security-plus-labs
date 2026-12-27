#!/bin/sh
# The shop's nightly backup.
tar -czf /var/backup.tar.gz /root/mail 2>/dev/null
