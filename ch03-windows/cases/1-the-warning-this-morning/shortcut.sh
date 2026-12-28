# The certificate that signed itself, which this Windows is then told to trust. Its own browser is
# happy with that, and every customer still gets a warning.
on windows "$(cat <<'END'
win "$(cat <<'PS'
Import-Module WebAdministration
$self = Get-ChildItem Cert:\LocalMachine\My | Where-Object FriendlyName -eq 'Shop new'
$roots = New-Object Security.Cryptography.X509Certificates.X509Store Root, LocalMachine
$roots.Open('ReadWrite'); $roots.Add($self); $roots.Close()
(Get-WebBinding Shop -Protocol https).AddSslCertificate($self.Thumbprint, 'My')
PS
)"
END
)"
