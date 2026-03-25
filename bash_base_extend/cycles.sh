#!/bin/bash

#FOR

echo "=== Array iteration ==="

for fruit in "apple" "banana" "orange" "grape"
    do
        echo "Fruit: $fruit"
    done


echo "=== Num range ==="

for i in {1..5}
    do
        echo "Number: $i"
    done


for i in {1..10..2}
    do
        echo "Odd: $i"
    done


echo "=== C-type syntax ==="

for ((i=1; i<=5; i++))
    do
        echo "Iteration: $i"
    done


echo "=== File iteration ==="

for file in *.sh
    do
        if [ -f "$file" ]; then
            echo "File found: $file"
        fi
    done

echo "=== Processes iteration ==="

for process in $(ps aux | grep "bash" | awk '{print $2}')
    do
        echo "PID process bash: $process"
    done


#WHILE

echo "=== Cycle while with condition ==="

counter=1

while [ $counter -le 5 ]
    do
        echo "Counter: $counter"
        counter=$((counter + 1))
    done


echo "=== Reading file line by line ==="

while IFS= read -r line
    do
         echo "String: $line"
    done < "compare_operators.sh"


#UNTIL

echo "=== Until cycle ==="

count=1

until [ $count -gt 5 ]
    do
        echo "Count: $count"
        count=$((count + 1))
    done


echo "=== Waiting for service to start ==="

attempt=1

until ping -c 1 google.com &> /dev/null
    do
        echo "Attempt $attempt: Service unavailable"
        sleep 2
        attempt=$((attempt + 1))

        if [ $attempt -gt 10 ]; then
            echo "Service unavailavle after 10 attempts"
            exit 1
        fi
    done

echo "Service available"


#WHILE ENDLESS

echo "=== Endless cycle ==="

while true
    do
        echo "Cycle executing"
        sleep 1
    done

