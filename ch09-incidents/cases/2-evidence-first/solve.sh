answer=""
on server 'pid=$(pgrep updater) && cp /proc/$pid/exe program.bin && scp -q program.bin analyst:evidence/ && kill $pid'
on analyst 'sha256sum evidence/program.bin >evidence/custody.txt; echo "Collected by the lab, $(date)" >>evidence/custody.txt'
