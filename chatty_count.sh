#!/usr/bin/env bash

echo "Starting Chatty Counter (PID: $$)..."
echo "I will print every few seconds for 5 minutes."

# Set the end time (300 seconds from now)
end=$((SECONDS + 300))
i=0

while [ $SECONDS -lt $end ]; do
    ((i++))
    
    # We use a simple math trick to print every ~1,000,000 loops 
    # so the screen doesn't scroll too fast to read.
    if (( i % 1000000 == 0 )); then
        echo "Count is at: $i | Time remaining: $((end - SECONDS))s"
    fi
done

echo "Final count reached: $i. Task Complete!"
