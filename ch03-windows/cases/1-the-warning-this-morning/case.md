# The warning this morning

sections: 3.5
objectives: 1.4 Certificates; 1.4 Self-signed
new exam: 1.3

## Complaint

"Since this morning, every customer gets a warning in the browser. I put the new certificate on the server myself, last week. So that can't be it."

## Your job

This case is on a real Windows Server, and you do it with the mouse. Windows is signed in already, so you need no password.

1. Open Windows. It comes in a new tab. When you see its blue desktop, come back here for the next task: `./lab.sh screen`
2. See what your customers see. On the desktop of Windows, double-click **Shop**. You get the warning that they get. The small grey line that starts with `NET::` says what is wrong. Read it.
3. Look at the certificate that customers get. Click **Not secure**, left of the address, and then **Certificate (not valid)**. Read who it was issued to, who issued it, and its dates. Click **OK** when you have seen them.
4. Open the list of all certificates on this server. Click the Start button at the bottom left, type `certlm.msc` and press Enter. Make the new window large with the square at its top right. Then double-click **Personal**, and double-click **Certificates**.
5. Find the one that is good for `https://shop`. Its name, its date and its issuer must all be right, and only one of the four has that. Remember its **Friendly Name**.
6. Give the website that certificate. Click Start, type `inetmgr` and press Enter. On the left, double-click **SHOP**, then **Sites**, and click **Shop** below it. On the right, click **Bindings**. Click the line that says `https`, and then **Edit**. At the bottom, under **SSL certificate**, choose the one you found. Click **OK**, and then **Close**.
7. See if the warning is gone. Click the browser at the bottom of the screen, and then the round arrow left of the address. You should see the shop, as a customer does.
8. Check your work: `./lab.sh check`

## Hints

1. Task 2: The words after `CERT` are the reason. `DATE` is about the dates, `COMMON_NAME` about the name, and `AUTHORITY` about who issued it.
2. Task 5: Go through the four, and drop each one with something wrong: a date in the past, or another name than `shop`.
3. Task 5: Two are left. In one, Issued To and Issued By are the same, so it signed itself. Anybody can make one like that. Browsers trusted the old certificate, so look for the same issuer.
4. Task 6: Is **Edit** grey? Click the line with `https` first.
5. Task 7: Is there still a warning? Read the line with `NET::` again, because the reason may be another one now. Then choose another certificate, as in task 6.

## Afterwards

The new certificate was on the server, but the website still used the old one, and that ended yesterday. Putting a certificate on a server and telling the website to use it are two steps. The second one was forgotten, and nobody noticed until the old one expired.

The other two would have given a warning as well. `Shop new` is **self-signed**: nobody that browsers trust vouches for it. `Mail` is a good certificate, but for another name.

**In a real job:** two names are worth remembering. `certlm.msc` shows the certificates of a Windows computer, and `inetmgr` manages its websites. After you replace a certificate, always look at the website as a visitor. Only that shows which certificate it uses.

**On the exam:** a browser wants the right name, dates that include today, and an issuer it trusts. A self-signed certificate is fine for a test at home, and wrong for customers.

## Ways

### Everything in one window

When the website is the only thing you came for.

- On **windows**, click Start and type: `inetmgr`
- Double-click **SHOP**, and then **Server Certificates** in the middle. That is the same list. Make the window large to see the dates.
- Then give the website the right one, with **Bindings**, as you did.

### With PowerShell

When you have many servers, or do this every few months.

- On **windows**, right-click Start and click **Windows PowerShell (Admin)**. Then list the certificates: `Get-ChildItem Cert:\LocalMachine\My | Format-Table FriendlyName, Subject, Issuer, NotAfter`
- Take the right one: `$new = Get-ChildItem Cert:\LocalMachine\My | Where-Object FriendlyName -eq 'Shop new 2'`
- Give it to the website: `(Get-WebBinding Shop -Protocol https).AddSslCertificate($new.Thumbprint, 'My')`

### Only look, without a browser

When you want to know quickly if a website's certificate is good. It says `200 OK`, or in one line what is wrong. `--ssl-no-revoke` leaves out the question if the certificate was withdrawn, because this lab has no list of those.

- On **windows**, in PowerShell: `curl.exe --ssl-no-revoke -I https://shop`
