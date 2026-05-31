function four_letters() {
    word=$1
    echo ${word:0:4}
}

function num_of_files() {
    word=$1
    count=$(ls | grep -c "^$word")
    echo "$count"
}

for name_of_file in *; do
	if [ -f "$name_of_file" ]; then
		dir_name=$(four_letters "$name_of_file")
		if [ -d "$dir_name" ]; then
			mv "$name_of_file" "$dir_name"
		else
			count=$(num_of_files "$dir_name")
			if [ "$count" -ge 2 ]; then
				mkdir "$dir_name"
				mv "$name_of_file" "$dir_name"
			fi
		fi
	fi
done

