user_n=$1

fact() {
    local current_n=$1
    if [[ "$current_n" -le 1 ]]; then
        echo 1
    else
        local prev=$(fact $((current_n - 1)))
        echo $((current_n * prev ))
    fi
}

result=$(fact "$user_n")
echo "$result"