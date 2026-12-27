answer=""
on pc 'file=$(sha256sum downloads/* | grep -f fingerprints.txt | sed "s/.* //"); mv "$file" quarantine/ && chmod 000 quarantine/*'
