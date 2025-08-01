#Create a script that checks the size of a specified directory and warns if it exceeds a certain limit (e.g., 100MB).

#Author : Dax Patel
#Created date: 23 Jan,2025
#File name: SS_08.sh


# Set the size limit in MB
LIMIT=100

# Prompt the user to enter the directory path
read -p "Enter the directory path to check: " path

# Check if the directory exists
if [ ! -d "$path" ]; then
    echo " Directory '$path' does not exist."
    exit 1
fi

# Get the size of the directory in MB using the 'du' command
size=$(du -sm "$path" | awk '{print $1}')

# Check if the directory size exceeds the limit
if (( size > LIMIT )); then
    echo " The size of '$path' is ${size}MB, which exceeds the limit of ${LIMIT}MB."
else
    echo "The size of '$path' is ${size}MB, which is within the limit of ${LIMIT}MB."
fi

