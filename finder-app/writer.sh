#!/bin/sh

if  [ $# -ne 2 ]
then
        echo "missing input argument"
        exit 1
else
        file="$1"
        text="$2"
        dir=$(dirname "$file")
        if [ ! -d "$dir" ]
        then
                mkdir -p "$dir"
        fi
        echo "$text" > "$file"
        exit 0
fi
