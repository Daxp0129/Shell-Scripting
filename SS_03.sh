#Write a script to compare three numbers and print the largest one. (Take User Input ) 

#Author : Dax Patel
#Created date: 21 Jan,2025
#File name: SS_03.sh


#get the three number from the user
read -p "Enter the First number: " num1
read -p "Enter the second number: " num2
read -p "Enter the third number: " num3 

#check the inputs are valid numbers

if ! [[ "$num1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || \
   ! [[ "$num2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || \
   ! [[ "$num3" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then 
     echo "not a valid."
     exit 1
fi

# compare and find the largest numbers

if (( $(echo "$num1 >= $num2" | bc ) && $(echo "$num1 >= $num3" | bc ) )); then
    echo "The largest number is: $num1"
elif (( $(echo "$num2 >= $num1" | bc ) && $(echo "$num2 >= $num3" | bc ) )); then
    echo "The largest number is: $num2"
else
    echo "The largest number is: $num3"
fi





