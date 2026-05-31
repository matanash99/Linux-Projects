read -p "Enter positive number: " NUM
echo "Enter ${NUM} positive numbers:"
read -a ARRAY

sum=0
max=${ARRAY[0]}

for num in "${ARRAY[@]}"
do
	sum=$((sum + num))
	if (( num > max )); then
        	max=$num
    	fi
done

echo "Sum: $sum"
echo "Max: $max"
