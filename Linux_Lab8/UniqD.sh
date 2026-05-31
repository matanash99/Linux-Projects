tmp_seen="temp1"
tmp_duplicates="temp2"

> "$tmp_seen"
> "$tmp_duplicates"

while IFS= read -r line; do
    if grep -Fxq "$line" "$tmp_seen"; then
        if ! grep -Fxq "$line" "$tmp_duplicates"; then
            echo "$line" >> "$tmp_duplicates"
        fi
    else
        echo "$line" >> "$tmp_seen"
    fi
done < "$1"

cat "$tmp_duplicates"

rm -f "$tmp_seen" "$tmp_duplicates"
