# The rule on Staff, made stronger with Enforced. It still hangs on the wrong place.
on windows "win \"Set-GPLink -Name 'Lock after five mistakes' -Target 'OU=Staff,DC=corner,DC=lan' -Enforced Yes; gpupdate /force\" >/dev/null"
