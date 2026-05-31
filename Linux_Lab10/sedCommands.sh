change() {
    sed "s/cat/dog/g" animals.txt > updated_animals.txt
}

print() {
    local file=$1
    sed -n "3p" "$file"
}

replace() {
    sed -i "s/apple/orange/g; s/banana/grape/g" fruits.txt
}

replaceBak() {
    sed -i.bak "s/linux/Linux/g" manual.txt
}

delete() {
    sed -i '10,20d' log.txt
}