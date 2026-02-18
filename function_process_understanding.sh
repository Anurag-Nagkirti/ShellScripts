#!/bin/bash

# Print PID at the very start
echo "--- Script Started ---"
echo "Main Script PID: $$"
echo "----------------------"

# 1. Define the Function
my_function() {
    echo "  [Inside Function] I am now running."
    echo "  [Inside Function] My PID is: $$"
    echo "  [Inside Function] (Notice it is the same as the script!)"
}

# 2. Progress log
echo "Calling the function now..."

# 3. Execution
my_function

# 4. Final Check
echo "----------------------"
echo "Function execution finished."
echo "Final Script PID check: $$"
echo "--- Script Ended ---"
