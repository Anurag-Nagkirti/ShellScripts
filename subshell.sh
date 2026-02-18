#!/usr/bin/env bash
MY_VAR="Original"

(
  # Inside the subshell
  MY_VAR="Changed"
  cd /tmp
  echo "Subshell says: Variable is $MY_VAR and I am in $(pwd)"
)

# Back in the parent shell
echo "Parent says: Variable is $MY_VAR and I am in $(pwd)"
