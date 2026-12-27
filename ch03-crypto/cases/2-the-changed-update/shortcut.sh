# The site that fails its checksum was damaged, not changed on purpose.
answer=$(on client 'cd updates; for site in *; do (cd $site; sha256sum -c SHA256SUMS >/dev/null 2>&1 || echo $site); done')
