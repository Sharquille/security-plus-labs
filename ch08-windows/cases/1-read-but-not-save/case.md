# She can read it, but not save it

sections: 8.2
objectives: 2.5 Access control list (ACL); 2.5 Permissions; 4.6 Permission assignments and implications
new exam: 3.2

## Complaint

"Eva from support can open our price list, but she can't save it. I gave Support the right to change it myself, and I can show you. So it must be her computer. If you can't find it, just give everybody all rights. We open in ten minutes."

## Your job

This case is on a real Windows Server, and you do it with the mouse. Windows is signed in already, so you need no password.

1. Open Windows. It comes in a new tab. When you see its blue desktop, come back here for the next task: `./lab.sh screen`
2. See what happens to Eva. On the desktop, double-click **Try as Eva**. It goes to the folder over the network with her name, as her own computer does, and says what she can do. Click **OK**. Then do the same with **Try as Sam**. Sam is from the shop floor, and must only read the prices.
3. Check if your boss is right. Click the yellow folder at the bottom of the screen, then **This PC** on the left, and double-click **Local Disk (C:)**. Right-click the folder **Prices**, and click **Properties**. Click **Security** at the top, and then **Support** in the upper list. The lower list says what they can do. (`lab` is you.)
4. Look at the second list, the one for whoever comes over the network. The network is a second door, with its own rights. In the same window, click **Sharing** at the top, then **Advanced Sharing**, and then **Permissions**. Click **Support**, and compare its list with the first one.
5. Repair the door that stops Eva, and only for the people who need it. Then click **OK**, again **OK**, and **Close**.
6. Be Eva again, with **Try as Eva**, and then Sam, with **Try as Sam**. Eva should be able to save, and Sam shouldn't.
7. Check your work: `./lab.sh check`

## Hints

1. Task 3: **Modify** means open, save and delete. So your boss is right about this list.
2. Task 4: The names are the same, but the rights are called **Full Control**, **Change** and **Read** here. To save something, you need **Change**.
3. Task 5: Click **Support** in the upper list, and tick **Change** below **Allow**. Leave **Shop floor** as it is.
4. Task 6: Can Eva still not save? Open **Permissions** again, and look if **Change** is ticked for **Support**.

## Afterwards

A shared folder has two lists of rights. The **NTFS** rights, under **Security**, always count. The **share** rights, under **Sharing**, only count for people who come over the network. Those people must get through both, so the strictest one wins. Support could **Modify** at the first door, and only **Read** at the second.

That is why it looked right to your boss. On the server itself you only pass the first door, and everything works.

All rights for everybody would have worked in ten seconds. Then Sam could change the prices, and Ana from finance, who has nothing to do there, could too. So could a virus on any computer in the company.

**In a real job:** many companies let the share give **Change** to the groups that need the folder, and do the fine work with NTFS. Then there is one place to look. And always try it as the user, because as an administrator everything works.

**On the exam:** over the network, the strictest of the two wins. On the computer itself, only NTFS counts. Within one list, rights add up, and **Deny** wins from **Allow**. One exception: an Allow on the file itself wins from a Deny that it only got from the folder above.

## Ways

### Ask Windows what somebody can do

When somebody is in many groups, and adding it up yourself takes too long. It looks at both doors, and names the one that says no.

- On **windows**, open the disk. Click Start, and type: `C:\`
- Right-click **Prices**, and click **Properties**, **Security**, **Advanced**, and then **Effective Access**.
- Click **Select a user**, type `eva`, click **OK**, and then **View effective access**. Below **Access limited by** is the door that stops each right: **Share** or **File Permissions**.

### With PowerShell

When you want to see both doors below each other.

- On **windows**, right-click Start and click **Windows PowerShell (Admin)**. Then look at the share: `Get-SmbShareAccess Prices`
- Look at the folder: `icacls C:\Prices`
- Let Support change files over the network: `Grant-SmbShareAccess Prices -AccountName 'CORNER\Support' -AccessRight Change -Force`
