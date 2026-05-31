#A - search using grepN.sh
function search {
    local search_string=$1
    shift
    for item in "$@"; do
        if [ -d "$item" ]; then

            find "$item" -type f | while read -r file; do
                ./grepN.sh "$search_string" "$file" | sed "s|^|$file: |"
            done

        elif [ -f "$item" ]; then
            ./grepN.sh "$search_string" "$item" | sed "s|^|$item: |"
        fi
    done
}       

#B - print player goal sum
function player {
    local name="$1"
    local file="football.txt"
    awk -v target="$name" '
    $0 ~ target { print $0 sum += $3 }
    END { print "Total number of goals: " sum }
    ' "$file" #Goals in third column
}

#C - find best player using player function
function best_player {
    local most_goals=-1
    #Finding max amount of goals
    for current_player in "$@"; do
        #Get amount of goals (last word) using function: player
        local goals=$(player "$current_player" | tail -n 1 | awk '{print $NF}')
        if [ "$current_goals" -gt "$most_goals"]; then
            most_goals="$current_goals"
        fi
    done

    #Printing all players that have max amount
    for current_player in "$@"; do
        local goals=$(player "$current_player" | tail -n 1 | awk '{print $NF}')
        if [ "$current_goals" -eq "$most_goals"]; then
            echo "$current_player, $max_goals"
        fi
    done


}
