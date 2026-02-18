#!/usr/bin/env bash
# math_task.sh - Runs a heavy math loop for roughly 5 mins
echo "Math task started (PID: $$)"
end=$((SECONDS + 300)) # 300 seconds = 5 minutes

while [ $SECONDS -lt $end ]; do
    # Perform some useless math to keep the CPU busy
    echo "scale=10; $SECONDS / 7" | bc > /dev/null
done
echo "Math task finished!"
