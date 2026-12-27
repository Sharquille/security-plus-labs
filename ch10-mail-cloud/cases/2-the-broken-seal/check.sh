judged() { on partner "judge mail/$1.eml | tail -1 | grep '$2'"; }
want "Today's mail arrives, with its new signature" judged today delivered
want "Last week's mail still arrives" judged last-week delivered
want "The fake is still refused" judged fake refused
want "The rule for mail that fails is still strict" on partner 'dig +short TXT _dmarc.cornershop.example | grep -E "p=(reject|quarantine)" && dig +short TXT cornershop.example | grep -- "-all"'
