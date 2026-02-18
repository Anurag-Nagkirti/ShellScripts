#!/usr/bin/env bash
# count_task.sh - A simple high-speed counter
echo "Counter started (PID: $$)"
i=0
end=$((SECONDS + 300))

while [ $SECONDS -lt $end ]; do
    ((i++))
done
echo "Final count reached: $i"
