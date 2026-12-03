#! /usr/bin/env bash

#program=$(cat <"input.txt" | fold -w 1 -s | sort | uniq -c)

declare -A moves=(
	[g]="207"
	[o]="182"
	[r]="286"
	[v]="108"
	[y]="196"
)

order="rvgyo"

program=$(<input.txt)

newprogram=""
for (( j=0; j<${#order}; j++ )); do
	count=${moves[${order:j:1}]}
	for (( i=0; i<$count; i++ )); do
		newprogram="$newprogram${order:j:1}"
	done
done

echo $newprogram

exit

