#!/bin/bash

echo "=== System monitoirng ==="
echo "Date: $(date)"
echo "CPU load: $(uptime | awk '{print $10 $11 $12}')"
echo "Free memory: $(free -h | grep Mem | awk '{print $4}')"
echo "Hard disk memory:"
df -h / |tail -1
