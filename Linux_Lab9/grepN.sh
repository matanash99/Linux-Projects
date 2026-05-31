#!/bin/bash
search_string=$1
shift #@ - file names
num_files=$#

for file_name in "$@"; do
    line_count=0
    
    while IFS= read -r line || [ -n "$line" ]; do
        ((line_count++))
        if [[ "$line" == *"$search_string"* ]]; then
            if (( num_files == 1 )); then #searching in one file only
                echo "${line_count}:${line}"
            else
                echo "${file_name}:${line_count}:${line}" #searching in more then one file
            fi
        fi
    done < "$file_name"
done
