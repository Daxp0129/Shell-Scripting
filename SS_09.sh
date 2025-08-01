#Write a script to search for a given file name recursively in a specified directory and print the full path if found.

#Author : Dax Patel
#Created date: 23 Jan,2025
#File name: SS_09.sh


#User enter the directory to search
read -p "Enter the directory to search in: " path


#check if the directory exists
if [ ! -d "$path" ]; then
   echo "Directory '$path' does not exist."
   exit 1
fi

#user to enter the file name to search
read -p "Enter the file name to search for: " file_name


#check if the file name is empty
if [ -z "$file_name" ]; then
   echo "File name cannot be empty."
   exit 1
fi


#search file recursively using the 'find' command
result=$(find "$path" -type f -name "$file_name" 2>/dev/null)


#check if the file was found 
if [ -n "$result" ]; then
   echo "File '$file_name' found: "
   echo "$result"
else
   echo "File '$file_name' not found in '$path'."
fi

