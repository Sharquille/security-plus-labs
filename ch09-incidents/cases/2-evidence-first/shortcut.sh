# Everything is there, but not who collected it.
answer=""
on server 'pid=$(pgrep updater) && cp /proc/$pid/exe program.bin && scp -q program.bin analyst:evidence/ && kill $pid'
on analyst 'sha256sum evidence/program.bin >evidence/custody.txt; date >>evidence/custody.txt'
