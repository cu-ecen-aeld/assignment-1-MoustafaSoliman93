#!/bin/sh

dir=$1
pattern=$2

if [ $# -eq 2 ]
then
        if [ -d "$dir" ]
        then
                numberOfFiles=$(grep -r -l "$pattern" "$dir" | wc -l)
                numberOfmatchingLines=$(grep -c -r "$pattern" "$dir" | awk -F: '{sum += $2} END {print sum}')
                echo "The number of files are ${numberOfFiles} and the number of matching lines are ${numberOfmatchingLines}"
        else
                echo "Invalid directory"
                exit 1
        fi
else
        echo "missing input argument"
        exit 1
fi
