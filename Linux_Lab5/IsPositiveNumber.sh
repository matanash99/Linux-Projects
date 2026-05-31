read -p "Give me a number: " NUM1

if [ "$NUM1" -gt 0 ]; then
    echo -e "$NUM1 is positive\n"
elif [ "$NUM1" -lt 0 ]; then
    echo -e "$NUM1 is negative\n"
else
    echo -e "$NUM1 is 0\n"
fi
