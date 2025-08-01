#Write a script to  Read the Kernel log file to find the kernel panic , segmentation fault messages with full line with timestamp.

#Author : Dax Patel
#Created date: 30 Jan,2025
#File name: SS_16.sh

# Prompt the user for search term
read -p "Enter the search term: " search_term

# Define the kernel log file location
log_file="/var/log/kern.log"

# Check if the kernel log file exists
if [ ! -f "$log_file" ]; then
    echo "Kernel log file not found!"
    exit 1
fi

# Check if the user has entered a search term
if [ -z "$search_term" ]; then
    echo "Search term cannot be empty!"
    exit 1
fi

# Search for the user's input in the kernel log file
echo "Searching for '$search_term' messages..."

# Use grep to find matching lines with timestamps
grep -i "$search_term" "$log_file" | while read -r line
do
    echo "$line"
done
