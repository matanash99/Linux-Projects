replace() {
    local directory="$1"

    for item in "$directory"/*; do
        if [ -d "$item" ]; then
            replace "$item"
        elif [[ "$item" == *.txt ]]; then
            sed -i "s/2024/2025/g" "$item"
        fi
    done
}

replace "."