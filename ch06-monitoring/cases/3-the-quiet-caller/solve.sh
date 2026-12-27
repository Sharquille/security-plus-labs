answer=$(on sensor 'awk -F "[:,]" "NR > 1 { pair = \$4 \",\" \$5; t = \$1 * 3600 + \$2 * 60 + \$3; if (pair in last) { n[pair]++; gap = t - last[pair]; if (gap > 296 && gap < 304) steady[pair]++ } last[pair] = t }
	END { for (pair in n) if (n[pair] > 50 && steady[pair] / n[pair] > 0.9) print pair }" flows.csv | cut -d , -f 1')
