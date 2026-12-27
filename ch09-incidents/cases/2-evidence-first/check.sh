hash=$(cat .answer)
want "The analyst has the program, unchanged" on analyst "sha256sum evidence/* | grep $hash"
want "The custody file has its fingerprint" on analyst "grep $hash evidence/custody.txt"
# What is left without the fingerprint, and without the file's name next to it.
rest="sed 's#$hash  [^ ]*##; s#$hash##' evidence/custody.txt"
days='(mon|tues?|wed(nes)?|thu(rs)?|fri|sat(ur)?|sun)(day)?|jan(uary)?|feb(ruary)?|mar(ch)?|apr(il)?|may|june?|july?|aug(ust)?|sep(tember)?|oct(ober)?|nov(ember)?|dec(ember)?|utc|am|pm'
want "The custody file says when" on analyst "$rest | grep '[0-9]'"
want "The custody file says who" on analyst "$rest | tr -cs A-Za-z '\n' | grep -vixE '$days' | grep '[A-Za-z][A-Za-z]'"
want "The program on the server has ended" on server '! netstat -tln | grep :4444'
