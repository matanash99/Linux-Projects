permission="$1"

OLDIFS=$IFS
IFS=":"


for dir in $PATH; do
    if [ -d "$dir" ]; then
        count=$(ls -l "$dir" 2>/dev/null | grep "^permission" | wc -l)
    echo "$dir: $count"
    fi
done
IFS=$OLDIFS