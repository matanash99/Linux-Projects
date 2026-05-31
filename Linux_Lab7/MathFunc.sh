function mult() {
    result=1
    for NUM in "$@"
    do
        result=$((result * NUM))
    done
    echo "$result"
}

function isEven() {
    NUM=$1
    if ((NUM % 2 == 0)); then
        echo 1
    else
        echo 0
    fi
}

function numOfEvens() {
    count=0
    for NUM in "$@"
    do
        if ((NUM % 2 == 0)); then
            count=$((count + 1))
        fi
    done
    echo "$count"
}

function fibo() {
    numbers=$1
    a=0
    b=1
    for (( i = 0; i < numbers; i++ )); do
        echo -n "$a "
        temp=$a
        a=$b
        b=$((temp + b))
    done
    echo
}


function minMax() {
    min=$1
    max=$1
    for NUM in "$@"; do
        if ((NUM < min)); then
            min=$NUM
        fi

        if ((NUM > max)); then
            max=$NUM
        fi
    done
    echo -e "Min: $min\nMax: $max"
}

numbers="$@"

read -p "Choose function." choice

if [ "$choice" == "a" ]; then
    result=$(mult $numbers)
    echo "The result of mult is $result."
elif [ "$choice" == "b" ]; then
    result=$(isEven $numbers)
    echo "The result of isEven is $result."
elif [ "$choice" == "c" ]; then
    result=$(numOfEvens $numbers)
    echo "The result of numOfEvens is $result."
elif [ "$choice" == "d" ]; then
    result=$(fibo $numbers)
    echo "The result of fibo is $result."
elif [ "$choice" == "e" ]; then
    result=$(minMax $numbers)
    echo "$result"
else
    echo "Invalid option." >> Errors.er
fi
