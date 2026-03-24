#!/bin/bash

TARGET="192.168.1.1"

echo "Scanning ports on $TARGET"
for port in 22 80 443 8080; do
    nc -z -w 1 $TARGET $port 2>/dev/nul
    if [ $? -eq 0 ]; then
        echo "Port $port in open"
    fi
done
