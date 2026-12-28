# What a visitor gets, seen from outside Windows and with the right clock.
visit() { on windows "openssl s_client -connect 127.0.0.1:443 -servername shop -CAfile /root/ca/ca.crt $1 </dev/null 2>/dev/null | $2"; }
want "The shop's website answers" visit "" "openssl x509 -noout"
want "Its certificate is for the name shop" visit "" "openssl x509 -noout -checkhost shop | grep -q 'does match'"
want "It is valid today" visit "" "openssl x509 -noout -checkend 0"
want "A company that visitors trust signed it" visit "-partial_chain" "grep -q 'Verify return code: \(0\|10\) '"
