want "The MAC address that does not belong there" test "$(echo "$answer" | tr A-Z- a-z:)" = "$(cat .answer)"
