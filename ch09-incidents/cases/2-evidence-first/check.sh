hash=$(cat .answer)
want "The analyst has the program, unchanged" on analyst "sha256sum evidence/* | grep $hash"
want "The custody file has its fingerprint" on analyst "grep $hash evidence/custody.txt"
want "The custody file also says who and when" on analyst "grep -v $hash evidence/custody.txt | grep '[A-Za-z0-9]'"
want "The program on the server has ended" on server '! netstat -tln | grep :4444'
