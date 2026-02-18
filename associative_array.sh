#!/usr/bin/env bash

# Step 1: Mandatory declaration for Associative Arrays
declare -A user_shells

# Step 2: Assign values using string keys
user_shells["root"]="/bin/bash"
user_shells["alice"]="/usr/local/bin/zsh"
user_shells["bob"]="/bin/sh"

# Step 3: Access a specific value
echo "Root's shell is: ${user_shells["root"]}"

# Step 4: Access all keys (using the ! symbol)
echo "All users in array: ${user_shells[@]}"
