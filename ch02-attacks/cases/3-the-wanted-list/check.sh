hash=$(cat .answer)
want "The wanted file is no longer with the downloads" on pc "! sha256sum downloads/* | grep $hash"
want "It is in quarantine, unchanged" on pc "sha256sum quarantine/* | grep $hash"
want "Nobody has the right to open or start it" on pc 'test -n "$(ls quarantine)" && test -z "$(find quarantine -type f -perm /777)"'
want "The other seven files are where they were" on pc 'test "$(ls downloads | wc -l)" = 7'
