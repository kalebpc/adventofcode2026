#! /usr/bin/env bash

echo "" > out.txt

string="roygbv"

# part 1 input
#program=$(<input.txt)
# part 2 input
program="rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvgggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyoooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo"

#program="obbvb" # 16
#program="roygbv" # 11
#program="vbgyor" #30
#program="vvvvvv"

count=0

print_debug() {
	cat << EOF >> out.txt
programindexnum    : $2
programindexchar   : $1
tempindex          : $tempindex
count              : $count
program            : $program
slicedtempstring   : $tempstring

EOF
}

tempstring="$string"
if [ ${#program} -gt 25 ] ; then
	for (( i=0; i < (( ${#program} / 100 * 150 )); i++ )); do
		tempstring="$tempstring$string"
	done
else
	for (( i=0; i < 25; i++ )); do
		tempstring="$tempstring$string"
	done
fi

for (( i=0; i < ${#program}; i++ )); do

	getindex() {
		s="${tempstring%%${program:i:1}*}"
		echo ${#s}
	}
	tempindex=$( getindex )

	if [ $tempindex -eq 0 ] ; then
		# Replace first char in tempstring
		tempstring="x${tempstring:1}"
		# Get new tempindex
		tempindex=$( getindex )
	fi
	
	tempstring="${tempstring:$tempindex}"

	count=$(( $count + "$tempindex" ))
	
	#print_debug ${program:i:1} $i

done

echo "OUTPUT : $count"

