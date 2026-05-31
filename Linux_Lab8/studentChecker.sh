#!/bin/bash

calcStdNames() {
    cut -d' ' -f1 "$1" | sort | uniq -c | sort -k2
}

CalcGPA() {
    file="$1"
    year="$2"
    grep " $year " "$file" | sort -k4 -n
}

studentChecker() {
    file="$1"
    year="$2"

    calcStdNames "$file" > Names.txt
    CalcGPA "$file" "$year" > GPA.txt
}

studentChecker "$1" "$2"
