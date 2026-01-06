#!/bin/bash

# Path to populate directories from
path="/home"

# Populate directories array with directories in the specified path
#NOTES: It's only grabbing a directory of maxdepth 1 be wary of that when you're looking.
directories=($(find "$path" -maxdepth 1 -type d))

# Iterate through each directory
for dir in "${directories[@]}"

do
  echo "Directory: $dir"

  # Get last write time using stat command
  last_write_time=$(stat -c "%y" "$dir")

  formatted_date=$(date -d "$last_write_time" +"%Y-%m-%d")

  echo "Last Write Time: $formatted_date"

  echo

done
