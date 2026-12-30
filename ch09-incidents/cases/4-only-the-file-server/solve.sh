answer=$(on analyst 'cd windows
	name=$(grep ,7045, FILES.csv | grep 2026-12-28 | cut -d , -f 3)
	from=$(grep "4624,$name,3," FILES.csv | grep -vF 10.9.0.40 | cut -d , -f 5)
	computer=$(grep -F "$from " computers.txt | cut -d " " -f 2)
	grep ,10, "$computer.csv" | grep -v ",10\.9\." | cut -d , -f 3')
