# Made at night

sections: 9.2, 9.3
objectives: 4.9 OS-specific security logs; 4.8 Containment
new exam: 4.8

## Complaint

"This morning I found an account called **Help Desk**, and we don't have a help desk. I turned it off at once, so that is solved. Only an administrator can make accounts, and that is Tom. He says that he was asleep. Can you just tell him not to do it again?"

## Your job

This case is on a real Windows Server, and you do it with the mouse. Windows is signed in already, so you need no password.

1. Open Windows. It comes in a new tab. When you see its blue desktop, come back here for the next task: `./lab.sh screen`
2. Open the event logs of Windows. Click the Start button at the bottom left, type `eventvwr.msc` and press Enter. This is **Event Viewer**. Make it large. On the left, double-click **Windows Logs**, and then click **Security**. Windows writes here who signed in and who changed something, thousands of lines a day.
3. Show only the accounts that were made. Each kind of event has a number, and this one is **4720**. On the right, click **Filter Current Log**. Click in the field that says **<All Event IDs>**, type `4720`, and click **OK**. The newest one is at the top.
4. Find out who made each account. Double-click the first line. In the box at the top, below **Subject**, is who did it. Scroll down in that box: below **New Account** is who was made. Look at the time too. Click the arrow down at the right to see the next one, look at both names again, and go on until somebody else is below **Subject**. Remember every name.
5. See if one of them became an administrator. Close that window. On the right, click **Clear Filter**, and then **Filter Current Log** again. Click in the field **<All Event IDs>**, type `4728`, and click **OK**. That is "somebody was added to a group". Double-click the first line, and scroll down in the box: below **Member** is who was added, and below **Group** is where.
6. Open the search for accounts. Click Start, type `dsa.msc` and press Enter. This is **Active Directory Users and Computers**. On the left, right-click **corner.lan** and click **Find**.
7. Turn off every account that the intruder can use: the ones that were made, and the one that made them. Delete nothing, because somebody will investigate this. Type the name of an account as you saw it in the log, and click **Find Now**. It can have another name in the list, but it's the right one. Right-click it, and click **Disable Account**. For the next one, click **Clear All** and **OK** first. Does it say **Enable Account** there? Then that account is off already, so leave it.
8. Check your work: `./lab.sh check`

## Hints

1. Task 4: Two accounts were made last night, a few seconds apart. Your boss only found one of them.
2. Task 4: The older lines have `SHOP$` below **Subject**. That is the server itself, on the day when the company got its accounts. They are fine.
3. Task 7: The second one is called **Print Service**. A name like that is chosen so that nobody looks at it twice.
4. Task 7: Below **Subject** was `tom-admin`. Tom slept, but his administrator account didn't. In the search it is called **Tom Reed (admin)**. His daily account, **Tom Reed**, can stay on.

## Afterwards

Somebody had the password of Tom's administrator account. They made two accounts at night: one that is easy to find, and one with a boring name, which became an administrator. Your boss found the first one. With the second one, and with Tom's account, the intruder could have come back tonight.

Tom told the truth. A log says which **account** did something, not which **person**.

**In a real job:** remember three numbers. `4720` is a new account, `4728` is somebody added to a group of the whole company, such as Domain Admins, and `4625` is a sign-in that failed. Good companies get an alert for the first two. Next, Tom gets a new password and a second factor, and somebody finds out how the old one leaked.

**On the exam:** Windows has three logs that matter most: **Application**, **Security** and **System**. Who signed in and who changed rights is in Security. Turning off the accounts is **containment**. It comes before **eradication**, which removes them, and evidence stays as it is until then.

## Ways

### One filter for the whole story

When you know which kinds of events you are looking for. You see them in the order in which they happened.

- On **windows**, click Start and type: `eventvwr.msc`
- Click **Windows Logs**, **Security** and **Filter Current Log**. Put several numbers in the field, with commas: `4720,4722,4724,4728`
- That is an account made, turned on, given a password, and added to a group.

### With PowerShell

When there are many events, or more than one server.

- On **windows**, right-click Start and click **Windows PowerShell (Admin)**. Then list who made which account: `Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4720} | Format-Table TimeCreated, @{n='Made'; e={$_.Properties[0].Value}}, @{n='By'; e={$_.Properties[4].Value}}`
- Turn off an account, with its name in place of NAME: `Disable-ADAccount NAME`
