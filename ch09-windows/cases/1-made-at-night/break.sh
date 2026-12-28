# Last night, somebody who had the password of Tom's administrator account made two accounts with it.
# The clock of Windows goes back for that moment, so its log has the right times.
on windows "$(cat <<'END'
night=$(date -u -d "$(date -u +%Y-%m-%d) 03:12:00" +%s)
[ "$night" -lt "$(($(date +%s) - 3600))" ] || night=$((night - 86400))
win --agent guest-set-time "{\"time\": ${night}000000000}" >/dev/null
win "$(cat <<'PS'
$tom = New-Object pscredential 'CORNER\tom-admin', (ConvertTo-SecureString 'Welcome-to-Corner-26' -AsPlainText -Force)
$new = ConvertTo-SecureString 'Nobody-made-me-3' -AsPlainText -Force
New-ADUser 'Help Desk' -SamAccountName helpdesk -UserPrincipalName helpdesk@corner.lan -Path 'OU=Staff,DC=corner,DC=lan' -AccountPassword $new -Enabled $true -Credential $tom
Start-Sleep 2
New-ADUser 'Print Service' -SamAccountName svc-print -UserPrincipalName svc-print@corner.lan -Path 'CN=Users,DC=corner,DC=lan' -AccountPassword $new -Enabled $true -Credential $tom
Add-ADGroupMember 'Domain Admins' svc-print -Credential $tom
PS
)"
win --agent guest-set-time "{\"time\": $(date +%s)000000000}" >/dev/null
win 'Disable-ADAccount helpdesk'
END
)"
