#Write a script to take two numbers as input and perform addition, subtraction, multiplication, and division.
#Author : Dax Patel 
#Created date: 20 Jan,2025
#File name: SS_01.sh


# Define a threshold for large numbers
threshold=1000000000

#enter the first number using echo,read
echo "Enter the first number:"
read num1

#enter the second number using echo,read
echo "Enter the second number:"
read num2

#Check if num1 and num2 are valid numbers

if ! [[ "$num1" =~ ^[0-9]+$ ]]  || ! [[ "$num2" =~ ^[0-9]+$ ]]; then
     echo "one or both inputs are not valid num."
     exit 1
fi

#perform  the addition 
addition=$((num1 + num2 | bc ))

#perform the substraction 
subtraction=$((num1 - num2 | bc ))

#perform the multiplication
multiplication=$((num1 * num2 | bc ))

# Check if num2 is 0 to avoid division by zero

if [ "$num2" -eq 0 ]; then
    division="undefined (cannot divide by zero)"
else
     division=$(echo "scale=2; $num1 / $num2" | bc)
fi

# Display the result of the calculation

echo "Add: $num1 + $num2 = $addition"
echo "Sub: $num1 - $num2 = $subtraction"
echo "Mul: $num1 * $num2 = $multiplication"
echo "Div: $num1 / $num2 = $division"

