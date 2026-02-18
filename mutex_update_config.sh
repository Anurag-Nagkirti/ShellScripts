#!/usr/bin/env bash

# Define the file we want to protect and its lock companion
CONFIG_FILE="heavy.conf"
LOCK_FILE="${CONFIG_FILE}.lock"

# Ensure the config file exists so we can map a file descriptor to it
touch "$CONFIG_FILE"

echo "Attempting to update $CONFIG_FILE..."

# We use File Descriptor 100 to manage the lock
(
  # -x: Exclusive lock
  # -n: Fail immediately if another process has the lock
  flock -x -n 100 || {
    echo "CRITICAL: $CONFIG_FILE is currently being edited by another process!"
    echo "Please try again in a few moments."
    exit 1
  }

  # --- CRITICAL SECTION START ---
  echo "Lock acquired. Updating configuration..."
  
  # Simulate a heavy writing process
  echo "# Updated on $(date)" >> "$CONFIG_FILE"
  echo "Setting parameter_x = true" >> "$CONFIG_FILE"
  
  # Simulate time-consuming processing
  sleep 5 
  
  echo "Update complete."
  # --- CRITICAL SECTION END ---

) 100>"$LOCK_FILE"

# The lock is automatically released here as the subshell closes FD 100
