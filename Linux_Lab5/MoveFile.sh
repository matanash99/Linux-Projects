read -p "Enter a string: " NAME

if [ -f "Lab5/$NAME" ]; then
    echo -e "There is a file called $NAME.\n"
else
    touch "$NAME"
fi

NAMEdir="${NAME}dir"

if [ -d "Lab5/$NAMEdir" ]; then
    echo -e "There is a directory called $NAMEdir.\n"
else
    mkdir "$NAMEdir"
fi

mv "$NAME" "$NAMEdir"
