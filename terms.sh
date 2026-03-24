#!/bin/bash

read -p "Enter number: " NUMBER

if [ $NUMBER -gt 10 ]; then
    echo "Number $NUMBER is  greater than 10"
elif [ $NUMBER -eq 10 ]; then
    echo "Number $NUMBER is equeals 10"
else 
    echo "Number $NUMBER is lesser than 10"
fi

FILE="/etc/passwd"

if [ -f "$FILE" ]; then
    echo "File $FILE is exist"
    
    if [ -r "$FILE"  ]; then
        echo "File $FILE is readable"
    fi
else
    echo "File is not exist"
fi
