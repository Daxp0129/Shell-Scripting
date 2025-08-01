#Create a script that checks if a specific process (given as an argument) is running and prints a message if it is not.

#Author : Dax Patel
#Created date: 22 Jan,2025
#File name: SS_06.sh

# The user to enter the process name
echo "Enter the process name to check:"
read process_name  

# Check if the user entered a process name
if [ -z "$process_name" ]; then
    echo "No process name entered."
    exit 1
fi

#check if the process is running using pgrep

if pgrep -i "$process_name" > /dev/null; then
   echo "process '$process_name' is running."
else
   echo "process '$process_name' is not running."
fi
