want "The hardware address of the false gateway" test "$(echo "$answer" | tr A-Z- a-z:)" = "$(cat .answer)"
