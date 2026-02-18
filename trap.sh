#!/bin/bash

# 1. Define the cleanup function
cleanup() {
    echo -e "\n--- 🧹 Cleaning up temporary files... ---"
    rm -f /tmp/my_temp_data.txt
    echo "Done. Script is now exiting."
}

# 2. SET THE TRAP
# This says: "If you see EXIT, SIGINT (Ctrl+C), or SIGTERM, run the cleanup function."
trap cleanup EXIT SIGINT SIGTERM

# 3. Do some work
echo "Starting script [PID: $$]"
touch /tmp/my_temp_data.txt
echo "Created /tmp/my_temp_data.txt"

echo "I am working... (Press Ctrl+C to interrupt me!)"
sleep 10  # This gives you time to try and kill the script

echo "Work finished successfully."
