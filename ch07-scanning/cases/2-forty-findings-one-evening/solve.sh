answer=$(on scanner "grep ',yes,internet\$' findings.csv | sort -t , -k 4 -rn | head -1 | cut -d , -f 1")
