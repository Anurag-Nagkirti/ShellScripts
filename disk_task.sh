#!/usr/bin/env bash
# disk_task.sh - Continuously logs disk usage
echo "Disk monitor started (PID: $$)"
end=$((SECONDS + 300))

while [ $SECONDS -lt $end ]; do
    df -h > /tmp/disk_usage_scan.txt
    # We just loop as fast as possible without sleep
done
echo "Disk monitor finished!"
