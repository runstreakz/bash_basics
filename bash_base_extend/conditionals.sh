#!/bin/bash

number=10

if [ $number -gt 5 ]; then
    echo "Num greater than 5"
fi


score=85

if [ $score -ge 90 ]; then
    echo "Score: A"
elif [ $score -ge 80 ]; then
    echo "Score: B"
elif [ $score -ge 70 ]; then
    echo "Score: C"
else
     echo "Score: F"
fi


filename="script.sh"

if [ -f "$filename" ]; then
    echo "File $filename is esixt"

    if [ -x "$filename" ]; then
        echo "File $filename is executable"
    else
        echo "File $filename is not executable"
    fi

else
    echo "File $filename is not exist"
fi


# -d : существует ли директория
# -r : доступен для чтения
# -w : доступен для записи
# -x : исполняемый
