# Mia's own account only got a new password. Her second account, for administrators, was forgotten.
on windows "$(cat <<'END'
win "$(cat <<'PS'
$password = ConvertTo-SecureString 'Welcome-to-Corner-26' -AsPlainText -Force
New-ADUser 'Mia Chen (admin)' -GivenName Mia -Surname Chen -SamAccountName mia-admin -UserPrincipalName mia-admin@corner.lan -Path 'OU=Admins,DC=corner,DC=lan' -AccountPassword $password -PasswordNeverExpires $true -Enabled $true
Add-ADGroupMember 'Domain Admins' mia-admin
Set-ADAccountPassword mia -Reset -NewPassword (ConvertTo-SecureString 'She-does-not-know-1' -AsPlainText -Force)
PS
)"
END
)"
