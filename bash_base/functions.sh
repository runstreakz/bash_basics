#!/bin/bash

greet_user() {
    local name=$1
    echo "Hello, $name!"
    return 0
}

check_file() {
    if [ -f "$1" ]; then
        return 0
    else 
        return 1
    fi
}

greet_user "Danil"

if check_file "/etc/hosts"; then
    echo "File is exist"
else 
    echo "File not found"
fi
