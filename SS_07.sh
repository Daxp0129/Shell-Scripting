#Write a script that adds a new user to the system (requires root privileges) and set a default password.

#Author : Dax Patel
#Created date: 22 Jan,2025
#File name: SS_07.sh


#Check if the script is being run as root
if ! [ "$(id -u)" -ne 0 ]; then
  echo "run script in root mode only"
  exit 1
fi

#Prompt for the username
read -p "Enter the username to add: " username


#Check if the username is provided or not.
if [ -z "$username" ]; then
  echo "User name can't be empty."
  exit 1
fi

#Set the default password
DEFAULT_PASSWORD="password123"

#Add the user
useradd -m "$username"

#Set the default password for the user
echo "$username:$DEFAULT_PASSWORD"

#Confirm user has been added successfully
echo "User '$username' has been added successfully with default password '$DEFAULT_PASSWORD'."

