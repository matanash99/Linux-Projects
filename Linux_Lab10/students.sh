infile="$1"
outfile="OSStudents.data"

{
    read -r header #skip first line

    while read -r line; do
        
        words=($line)
        id=${words[0]}
        name=${words[1]}
        python=${words[3]}
        linux=${words[5]}
        
        if [[ "$python" -gt 56 && "$linux" -gt 56 ]]; then
            
            average=$(( (python + linux) / 2 ))
            
            echo "$average $id $name"
        fi
    done 

} < "$infile" | sort -rn | while read -r avg id name; do #sort what returned from {}  
    echo "$id $name"
done > "$outfile"

final_count=$(wc -l < "$outfile") #count students that passed

echo "Sum: $final_count students" >> "$outfile"