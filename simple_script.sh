#!/usr/bin/env bash

echo "Printing current resource usage of system..."

echo
df -h

echo "==============================================="

ps -aux

echo "==============================================="
echo 
free -h

echo "==============================================="
