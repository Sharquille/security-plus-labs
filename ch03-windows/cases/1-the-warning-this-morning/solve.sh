on windows "$(cat <<'END'
win "$(cat <<'PS'
Import-Module WebAdministration
$new = Get-ChildItem Cert:\LocalMachine\My | Where-Object FriendlyName -eq 'Shop new 2'
(Get-WebBinding Shop -Protocol https).AddSslCertificate($new.Thumbprint, 'My')
PS
)"
END
)"
