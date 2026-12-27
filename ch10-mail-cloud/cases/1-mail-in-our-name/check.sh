judged() { on partner "judge mail/$1.eml | tail -1 | grep '$2'"; }
want "The thief's mail is refused" judged 2 refused
want "The shop's own mail arrives" judged 1 delivered
want "The newsletter arrives too" judged 3 delivered
want "SPF fails everybody else" on partner 'dig +short TXT cornershop.example | grep -- "-all"'
