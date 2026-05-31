read -p "Enter the number: " NUM1

count=$(ls -l | grep "^-" | wc -l)

if [ "$count" -eq "$NUM1" ]; then
    echo -e "You have entered $NUM1 and that equals the number of files.\n"
else
    echo -e "The number of files does not equal $NUM1 that you entered.\n"
fi
