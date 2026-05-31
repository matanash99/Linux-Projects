#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <number_of_places>"
    exit 1
fi

num_places=$1

scores_file="scores_file.txt"
vetoed_file="vetoed_file.txt"

> "$scores_file"
> "$vetoed_file"

while IFS= read -r line; do
    id=$(echo "$line" | cut -d ' ' -f1)
    score=$(echo "$line" | cut -d ' ' -f4)
    if [[ "$score" == "-NO"* ]]; then
        echo "$id" >> "$vetoed_file"
    fi
done < "Moogle.grades"

> "$scores_file"

for file in *.grades; do
    while IFS= read -r line; do
        id=$(echo "$line" | cut -d ' ' -f1)
        first_name=$(echo "$line" | cut -d ' ' -f2)
        last_name=$(echo "$line" | cut -d ' ' -f3)
        score=$(echo "$line" | cut -d ' ' -f4)

        if grep -q "^$id$" "$vetoed_file"; then
            continue
        fi

        existing_score=$(grep "^$id $first_name $last_name" "$scores_file" | cut -d ' ' -f4)

        if [ -z "$existing_score" ]; then
            echo "$id $first_name $last_name $score" >> "$scores_file"
        else
            new_score=$((existing_score + score))
            sed -i "s/^$id $first_name $last_name $existing_score\$/$id $first_name $last_name $new_score/" "$scores_file"
        fi
    done < "$file"
done

total_interviewees=$(wc -l < "$scores_file")
if [ "$total_interviewees" -lt "$num_places" ]; then
    echo "Not enough interviewees"
    exit 0
fi

sort -t ' ' -k4,4nr "$scores_file" | head -n "$num_places" | cut -d ' ' -f1-3

rm -f "$scores_file" "$vetoed_file"
