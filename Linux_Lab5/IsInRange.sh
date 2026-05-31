read -p "Give me a number: " NUM1

if [ "$NUM1" -ge 10 -a "$NUM1" -le 100 ]; then
    echo -e "$NUM1 is between 10 and 100\n"
else
    echo -e "$NUM1 is not between 10 and 100\n"
fi
