#!/bin/bash
file="example.txt"

# Safe way to handle every line perfectly
while IFS=read -r line; do
    echo "reading: $line"
    
done < "$file"
