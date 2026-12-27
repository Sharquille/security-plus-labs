judged() { on partner "judge mail/$1.eml | tail -1 | grep '$2'"; }
signed() { on partner "judge mail/$1.eml | grep 'DKIM *pass'"; }
want "Today's mail arrives" judged today delivered
want "Partners can check its new signature" signed today
want "Last week's mail still arrives" judged last-week delivered
want "Partners can still check its old signature" signed last-week
want "The fake is still refused" judged fake refused
want "The rule for mail that fails is still strict" on partner 'dig +short TXT _dmarc.cornershop.example | grep -E "p=(reject|quarantine)" && dig +short TXT cornershop.example | grep -- "-all"'
