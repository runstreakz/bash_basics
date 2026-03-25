#!/bin/bash

string1="hello"

string2="world"

if [ "$string1" = "$string2" ]; then
    echo "Stings equal"
else
    echo "Строки разные"
fi


a=10

b=20

if [ $a -eq $b ]; then echo "a = b"; fi

if [ $a -ne $b ]; then echo "a != b"; fi

if [ $a -lt $b ]; then echo "a < b"; fi

if [ $a -le $b ]; then echo "a <= b"; fi

if [ $a -gt $b ]; then echo "a > b"; fi

if [ $a -ge $b ]; then echo "a >= b"; fi



if [ $a -gt 5 ] && [ $a -lt 15 ]; then
    echo "a beetwin 5 и 15"
fi


if [ $a -lt 5 ] || [ $a -gt 15 ]; then
    echo "a <= 5 or >= 15"
fi
