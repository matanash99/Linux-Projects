count=1
> list
for file in *k*; do
	if [ -f "$file" ];then
		new_name="${file}${count}"
		mv "$file" "$new_name"
		echo "$new_name" >> list
		count=$((count +1))
	fi
done
sort -t 'k' -k2 list > FileList
rm list

