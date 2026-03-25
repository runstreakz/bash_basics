#!/bin/bash

#for

for i in 1 2 3 4 5; do
    echo "Iteration: $i"
done

for file  in *.txt; do
    echo "Checking file: $file"
done

for i in {1..5}; do
    echo "Number: $i"
done

#while

while read line; do
    echo "String: $line"
done < /etc/passwd

COUNT=1
while [ $COUNT -le 5 ]; do
    echo "Counter: $COUNT"
    ((COUNT++))
done
