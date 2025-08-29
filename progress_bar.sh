#!/usr/bin/bash


progress_bar(){
	local length=50
	local i=$1
	local len=$2
	local per_done=$((i*100/len))
	local num_bars=$((per_done*length/100))
	local s="[ "
	for (( j=0; j<num_bars;j++ )); do
		s+="\e[32m#\e[0m"
	done
	for (( j=num_bars; j<length; j++ )); do
		s+="."
	done
	s+=" ]"
	echo -ne "$s $current/$len ($per_done%)\r"
}

process_file(){
	local file=$1
	rm $file
	sleep .01
}

shopt -s globstar nullglob

echo "finding files"
#files=$(find . -name "*cache")

files=(./**/*cache)
len=${#files[@]}

echo "found $len files"
i=0
for file in "${files[@]}"; do
	progress_bar "$((i+1))" "$len"
	process_file "$file"
	((i++))
done
echo 
