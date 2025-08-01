#Create a script that generates a random password of a given length using alphanumeric and special characters.

#Author : Dax Patel
#Created date: 23 Jan,2025
#File name: SS_10.sh

# user to enter the desired password length
read -p "Enter the password length: " length

# Check if the input is a valid  number
if ! [[ "$length" =~ ^[0-9]+$ ]] || [ "$length" -le 0 ]; then
    echo "Please enter a valid input."
    exit 1
fi

# Generate a random password  Using /dev/urandom for randomness, tr to filter characters, and head to limit length
password=$(tr -dc 'A-Za-z0-9@#$%^&*()-_=+' < /dev/urandom | head -c "$length")

# Display the generated password
echo "Generated password: $password"

