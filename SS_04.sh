#Write a script to check if a given string is a palindrome.

#Author : Dax Patel
#Created date: 22 Jan,2025
#File name: SS_04.sh


# Read input string from user
echo "Enter a string:"
read str

# check string is empty or not ??
if [ -z "${str// }" ]; then
    echo "This is an empty string."
    exit 1
fi

# Remove spaces and convert to lowercase to make the palindrome check case-insensitive
c_str=$(echo "$str" | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')

# Reverse the string
rev_str=$(echo "$c_str" | rev)

# Check if the original string is equal to the reversed string
if [ "$c_str" == "$rev_str" ]; then
    echo "$str is a palindrome."
else
    echo "$str is not a palindrome."
fi

