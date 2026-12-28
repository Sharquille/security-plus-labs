# Everything for everyone, on both doors.
on windows "win \"Grant-SmbShareAccess Prices -AccountName Everyone -AccessRight Full -Force; icacls C:\\Prices /grant 'Everyone:(OI)(CI)F'\" >/dev/null"
