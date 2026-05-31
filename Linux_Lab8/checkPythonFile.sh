checkPythonFile() {
    python_file="$1"
    text_file="$2"
    output_file="${python_file%.py}Result.txt"


    
    python3 "$python_file" > "$output_file"

    diff "$output_file" "$text_file" > diff_result.txt

    if [ -s diff_result.txt ]; then
        echo "Your python code is wrong"
    else
        echo "Your python code is correct"
    fi

	#rm diff_result.txt
}

checkPythonFile "$1" "$2"
