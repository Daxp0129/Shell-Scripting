#Create a script that checks if a given number is even or odd. (Take User Input)

#Author : Dax Patel
#Created date: 21 Jan,2025
#File name: SS_02.sh


#get the number from the user
read -p "Enter a number: " num


# Check if the input is a valid number using a regular expression
if ! [[ "$num" =~ ^[-+]?[0-9]+$ ]]; then
  echo "not a valid number"
  exit 1
fi

#check if the number is even or odd
  
   if (( $num %2 == 0 )); then

     echo "$num is even."
else
     echo "$num is odd."
fi
