#File Globing  :  Create Files and Folders for  details entered :  
#Take  linux  username,  GID , firstname, taskid  as input
#Script should Create main directory : GID_Firstname Script should create TaskName wise subfolders Within TaskName sub folder generate all files as with an appropriate extension( .c / .h / .sh / .xls / .ko  / .a / .so ) 

#Author : Dax Patel
#Created date: 22 Jan,2025
#File name: SS_04.sh


# Prompt user for input
read -p "Enter Linux Username: " username
read -p "Enter GID: " gid
read -p "Enter First Name: " firstname
read -p "Enter Task Name: " taskname

# Validate input to ensure all required fields are entered
if [[ -z "$username" || -z "$gid" || -z "$firstname" || -z "$taskname" ]]; then
    echo "All fields are required!"
    exit 1
fi

# Create the main directory using GID and First Name
# This directory groups all tasks under a specific user
main_dir="${gid}_${firstname}"
mkdir -p "$main_dir"

# Create a subdirectory for the specific task under the main directory
task_dir="$main_dir/${taskname}_Module"
mkdir -p "$task_dir"

# Define file extensions that need to be created within the task folder
file_extensions=("c" "h" "sh" "xls" "ko" "a" "so")

# Generate files with the specified extensions inside the task directory
for ext in "${file_extensions[@]}"; do
    file_name="${gid}_${firstname}_${taskname}_Module_.${ext}"
    touch "$task_dir/$file_name"  # Create the file
done


echo "File and folder structure created successfully!"
