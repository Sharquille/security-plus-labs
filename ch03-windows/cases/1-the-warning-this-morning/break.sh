# The company's own authority signs, and Windows trusts it. The website still uses the certificate
# that ended yesterday, although the new one is on the server. The other two are no good either.
on windows "$(cat <<'END'
set -e
mkdir -p /root/ca && cd /root/ca && rm -f *
day() { date -u -d "@$(($(date +%s) + $1 * 86400))" +%Y%m%d%H%M%SZ; }
openssl req -x509 -newkey rsa:2048 -nodes -not_before "$(day -900)" -not_after "$(day 2700)" -subj "/O=Corner Shop/CN=Corner Shop CA" -keyout ca.key -out ca.crt 2>/dev/null
make() { # make <file> <friendly name> <name> <first day> <last day> [signed by itself]
	printf 'subjectAltName=DNS:%s\nextendedKeyUsage=serverAuth\n' "$3" >ext
	openssl req -newkey rsa:2048 -nodes -subj "/O=Corner Shop/CN=$3" -keyout "$1.key" -out "$1.csr" 2>/dev/null
	by="-CA ca.crt -CAkey ca.key"
	[ -z "${6:-}" ] || by="-signkey $1.key"
	openssl x509 -req -in "$1.csr" $by -extfile ext -not_before "$(day "$4")" -not_after "$(day "$5")" -out "$1.crt" 2>/dev/null
	openssl pkcs12 -export -name "$2" -inkey "$1.key" -in "$1.crt" -passout pass:lab -out "$1.pfx"
}
make old "Shop" shop -366 -1
make self "Shop new" shop -10 720 itself
make new "Shop new 2" shop -7 358
make mail "Mail" mail -120 245
say() { printf "\$%s = [Convert]::FromBase64String('%s')\n" "$1" "$(base64 -w0 "$2")"; }
win "$(say ca ca.crt; for one in old self new mail; do say $one $one.pfx; done; cat <<'PS'
foreach ($store in 'My', 'Root') { Get-ChildItem Cert:\LocalMachine\$store | Where-Object Subject -like '*O=Corner Shop*' | Remove-Item }
function add($store, $certificate) {
	$place = New-Object Security.Cryptography.X509Certificates.X509Store $store, LocalMachine
	$place.Open('ReadWrite'); $place.Add($certificate); $place.Close()
}
add Root (New-Object Security.Cryptography.X509Certificates.X509Certificate2 (, $ca))
$prints = foreach ($one in $old, $self, $new, $mail) {
	$certificate = New-Object Security.Cryptography.X509Certificates.X509Certificate2 $one, 'lab', 'MachineKeySet, PersistKeySet'
	add My $certificate
	$certificate.Thumbprint
}
Import-Module WebAdministration
(Get-WebBinding Shop -Protocol https).AddSslCertificate($prints[0], 'My')
PS
)"
END
)"
