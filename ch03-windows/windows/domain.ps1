# Gives the copy a small company: the domain corner.lan, with a few people and groups. Runs twice,
# with a restart in between: first the domain itself, then what is in it.
if ((Get-CimInstance Win32_ComputerSystem).DomainRole -lt 4) {
	$card = Get-NetAdapter | Where-Object Status -eq Up | Select-Object -First 1
	Set-NetIPInterface -InterfaceIndex $card.ifIndex -Dhcp Disabled
	Get-NetIPAddress -InterfaceIndex $card.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue | Remove-NetIPAddress -Confirm:$false
	New-NetIPAddress -InterfaceIndex $card.ifIndex -IPAddress 10.0.2.15 -PrefixLength 24 | Out-Null
	Set-DnsClientServerAddress -InterfaceIndex $card.ifIndex -ServerAddresses 127.0.0.1
	Install-WindowsFeature AD-Domain-Services, DNS, GPMC -IncludeManagementTools | Out-Null
	net user Administrator /passwordreq:yes | Out-Null
	$safe = ConvertTo-SecureString 'Tea-and-biscuits-7' -AsPlainText -Force
	Install-ADDSForest -DomainName corner.lan -DomainNetbiosName CORNER -InstallDns -SafeModeAdministratorPassword $safe -NoRebootOnCompletion -Force -WarningAction SilentlyContinue | Out-Null
	return 'The domain is made.'
}
for ($n = 0; $n -lt 90; $n++) { try { Get-ADDomain | Out-Null; break } catch { Start-Sleep 2 } }
Get-ADDomain | Out-Null
$root = 'DC=corner,DC=lan'
Add-ADGroupMember 'Domain Admins' lab
Set-ADUser lab -PasswordNeverExpires $true
Set-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon' DefaultDomainName CORNER
New-ADOrganizationalUnit Staff -Path $root -ProtectedFromAccidentalDeletion $false
New-ADOrganizationalUnit Groups -Path $root -ProtectedFromAccidentalDeletion $false
foreach ($group in 'Finance', 'Support', 'IT', 'Shop floor') { New-ADGroup $group -GroupScope Global -Path "OU=Groups,$root" }
$people = @{ 'Ana Lopez' = 'Finance'; 'Ben Smit' = 'Support'; 'Mia Chen' = 'Finance'; 'Tom Reed' = 'IT'; 'Eva Novak' = 'Support'; 'Sam Okoro' = 'Shop floor' }
$password = ConvertTo-SecureString 'Welcome-to-Corner-26' -AsPlainText -Force # the same for all, for the cases' scripts
foreach ($name in $people.Keys) {
	$first, $last = $name.Split(' ')
	New-ADUser $name -GivenName $first -Surname $last -SamAccountName $first.ToLower() -UserPrincipalName "$($first.ToLower())@corner.lan" -Path "OU=Staff,$root" `
		-Department $people[$name] -AccountPassword $password -PasswordNeverExpires $true -Enabled $true
	Add-ADGroupMember $people[$name] $first.ToLower()
}
# Whoever looks after the servers has a second account for that.
New-ADOrganizationalUnit Admins -Path $root -ProtectedFromAccidentalDeletion $false
New-ADUser 'Tom Reed (admin)' -GivenName Tom -Surname Reed -SamAccountName tom-admin -UserPrincipalName tom-admin@corner.lan -Path "OU=Admins,$root" -AccountPassword $password -PasswordNeverExpires $true -Enabled $true
Add-ADGroupMember 'Domain Admins' tom-admin
"The company has $((Get-ADUser -Filter * -SearchBase "OU=Staff,$root").Count) people."
