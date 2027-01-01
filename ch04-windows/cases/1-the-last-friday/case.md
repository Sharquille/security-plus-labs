# The last Friday

sections: 4.1, 4.4, 4.5
objectives: 4.6 Provisioning/de-provisioning user accounts; 4.6 Least privilege
new exam: 4.5

## Complaint

"Mia's last day was Friday. That evening I gave her account a new password, so she can't get in any more. But on Sunday, somebody looked at the salaries as an administrator. That can't have been her. And delete nothing, please: our lawyer may want to see it."

## Your job

This case is on a real Windows Server, and you do it with the mouse. Windows is signed in already, so you need no password.

1. Open Windows. It comes in a new tab. When you see its blue desktop, come back here for the next task: `./lab.sh screen`
2. Open the list of everybody who has an account. Click the Start button at the bottom left, type `dsa.msc` and press Enter. This is **Active Directory Users and Computers**. Make the window large with the square at its top right. On the left, click **corner.lan**, the name of the company's network. Then, on the right, double-click **Staff**.
3. End Mia's account. A new password isn't enough, because somebody could give her another one. Right-click **Mia Chen**, click **Disable Account**, and then **OK**. Her picture now has a small arrow down: nobody can sign in with it, and nothing is lost.
4. Find out who can open everything. On the left, click **Users**. On the right, double-click **Domain Admins** (the column is narrow, so you only see **Domain Ad...**), and click **Members** at the top. Everybody in this list is an administrator of the whole company. Look for somebody who shouldn't be in it. Then click **Cancel**.
5. End that account too. It's in another folder, so let Windows search: on the left, right-click **corner.lan** and click **Find**. Type the first name of that person next to **Name**, and click **Find Now**. Right-click the account that is still on, so without an arrow down, and click **Disable Account**.
6. Check your work: `./lab.sh check`

## Hints

1. Task 4: `lab` is you, and `Administrator` is always there. Two names are left. Who of them works here, and who left on Friday?
2. Task 5: Two accounts have her name. You ended the first one in task 3. The other one ends in **(admin)**.
3. Task 5: Can't you find it? Close the search, and click the folder **Admins** on the left.

## Afterwards

Mia had two accounts: one for her daily work, and one for work as an administrator. That is good practice. But everybody only thought of the first one, and the second still opened everything.

A new password doesn't end an account. It stays on, and it keeps its rights. **Disabled** stops every new sign-in, and can be undone. Deleted is gone: a new account with the same name doesn't get the old rights back, and the investigation loses its trail.

**In a real job:** `dsa.msc` is the tool that a help desk has open all day. When somebody leaves, search for the name, and not only for the account you know. Then look through the groups with many rights, first of all **Domain Admins**.

**On the exam:** ending accounts is called **de-provisioning**. Disable first, and delete later, when a policy says so. In a question with a list of accounts, look for the one that belongs to nobody any more.

## Ways

### Start with the search

When somebody leaves, because it finds all accounts with that name at once.

- On **windows**, click Start and type: `dsa.msc`
- Right-click **corner.lan**, click **Find**, type the name, and click **Find Now**.
- Right-click each one without an arrow down, and click **Disable Account**.

### With PowerShell

When somebody leaves every week, or when you want to be sure that you miss nobody.

- On **windows**, right-click Start and click **Windows PowerShell (Admin)**. Then list all accounts with that first name: `Get-ADUser -Filter "GivenName -eq 'Mia'" | Format-Table Name, SamAccountName, Enabled`
- End them all: `Get-ADUser -Filter "GivenName -eq 'Mia'" | Disable-ADAccount`
- See who has all rights: `Get-ADGroupMember 'Domain Admins' | Format-Table Name, SamAccountName`
