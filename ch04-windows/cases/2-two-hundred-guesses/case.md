# Two hundred guesses

sections: 4.4, 4.5
objectives: 4.5 Group Policy; 2.4 Account lockout; 4.6 Password concepts
new exam: 4.5

## Complaint

"Last night, somebody tried two hundred passwords on Ben's account. How is that possible? Last week I made a rule that an account locks after five mistakes. I put it on the folder Staff, because Ben is in there. Windows must be broken."

## Your job

This case is on a real Windows Server, and you do it with the mouse. Windows is signed in already, so you need no password.

1. Open Windows. It comes in a new tab. When you see its blue desktop, come back here for the next task: `./lab.sh screen`
2. See which rule really counts. Click the Start button at the bottom left, type `powershell` and press Enter. In the new window, type `net accounts` and press Enter. **Lockout threshold** is the number of failed sign-ins before an account locks. Leave this window open.
3. Look at where the rule was put. Click Start, type `gpmc.msc` and press Enter. This is **Group Policy Management**, the place for rules about all computers and people. Make it large. On the left, double-click **Forest: corner.lan**, then **Domains**, **corner.lan** and **Staff**. There it is, on the right: **Lock after five mistakes**. Directly below **corner.lan** is another one: **Default Domain Policy**. If a name on the left is cut off, rest the mouse on it to see all of it.
4. Open the policy for the whole company. Rules about passwords only count there, and that is **corner.lan**. Right-click **Default Domain Policy**, and click **Edit**. Make the new window large. On the left, below **Computer Configuration**, double-click **Policies**, **Windows Settings**, **Security Settings** and **Account Policies**, and then click **Account Lockout Policy**.
5. Set the rule. On the right, double-click **Account lockout threshold**. Replace the 0 by a number that stops somebody who guesses, but not somebody who types it wrong twice. Above it, it should now say **Account will lock out after**. Click **OK**. Windows suggests how long the lock takes. Click **OK** again.
6. Let Windows use it now, and not in a few minutes. Click the blue PowerShell window at the bottom of the screen, type `gpupdate /force` and press Enter. When it is ready, type `net accounts` again, and look at **Lockout threshold**.
7. Check your work: `./lab.sh check`

## Hints

1. Task 2: **Never** means that an account doesn't lock, and that anybody can go on guessing.
2. Task 4: Can't you see **Policies**? Then double-click **Computer Configuration** first. Everything you need is below that, and nothing below **User Configuration**.
3. Task 5: Five is a usual number. With 0, an account never locks. If you can't change the number, tick **Define this policy setting** first.
4. Task 6: Is it still **Never**? Look at the number in the list from task 5. If it is still 0, set it again. If it is right, read the name at the top left of that window: it must be **Default Domain Policy**.

## Afterwards

The rule was fine, and Windows did nothing wrong. The rule was in the wrong place. Accounts of a company belong to the **domain**, so Windows takes the rules for their passwords and locks from policies on the domain itself. The same rule on a folder such as **Staff** changes nothing for them, and Windows doesn't warn you.

The lock ends by itself after some minutes. That matters, because otherwise somebody could lock out the whole company on purpose, with five wrong passwords for each name.

**In a real job:** don't trust that a rule exists. Look at what counts, as you did with `net accounts`. And know its limit: somebody who tries **one** password on every account stays below the number. For that, you need a second factor, and somebody who reads the log.

**On the exam:** Group Policy is applied in this order: the computer itself, site, domain, folder (**OU**). The last one wins. Password and lockout rules for the domain's accounts are the exception. **Threshold** is how many mistakes, **duration** is how long the lock takes.

## Ways

### Put the good rule in the right place

When the policy itself is right, and only its place is wrong. It keeps your rule apart from Windows' own.

- On **windows**, click Start and type: `gpmc.msc`
- Right-click **corner.lan**, and click **Link an Existing GPO**. Choose **Lock after five mistakes**, and click **OK**.
- Click **corner.lan**. In the list on the right, click your rule and then the arrow up, so that it stands above the **Default Domain Policy** and wins.
- Let Windows use it now, in PowerShell: `gpupdate /force`

### With PowerShell

When you only want to read or set this one rule.

- On **windows**, right-click Start and click **Windows PowerShell (Admin)**. Then see all rules for passwords: `Get-ADDefaultDomainPasswordPolicy`
- Set the lock: `Set-ADDefaultDomainPasswordPolicy corner.lan -LockoutThreshold 5 -LockoutDuration 0:30 -LockoutObservationWindow 0:30`
- See which accounts are locked: `Search-ADAccount -LockedOut`
