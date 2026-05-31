function first_names() {
    cut -d' ' -f1,3 ComposersFile > FirstYear
}

if [[ $1 == "FN" ]]; then
    cut -d' ' -f1 ComposersFile > FN
fi

if [[ $1 == "LN" ]]; then
    cut -d' ' -f2 ComposersFile > LN
fi

if [[ $1 == "Year" ]]; then
    cut -d' ' -f3 ComposersFile > Year
fi

if [[ $1 == "Country" ]]; then
    cut -d' ' -f4 ComposersFile > Country
fi

first_names
