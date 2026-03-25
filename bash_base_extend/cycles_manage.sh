#!/bin/bash

echo "=== break cycle ==="

for i in {1..10}
    do
        if [ $i -eq 6 ]; then
            echo "Break when iteration = 6"
            break
        fi
        echo "Current num: $i"
    done


echo "=== continue iteration ==="

for i in {1..5}
    do
        if [ $i -eq 3 ]; then
            echo "Skip 3"
            continue
        fi
        echo "Current num: $i"
    done
