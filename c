#!/bin/bash
read -p "Enter the path of the file in which you want to find the occurunce of each word: " file_path
if [ -z $file_path ]
then 
 echo "File path can not be Empty....!!"
elif [ ! -f $file_path ]
then
 echo "File $file_path does not Exist....!!"
elif [ ! -s $file_path ]
then
 echo "File $file_path is Empty.....!!"
else
 echo "The occurunce of the words is as follows: "
 cat "$file_path" | tr -c '[:alnum:]' '[\n*]' | tr '[:upper:]' '[:lower:]' | sort | uniq -c | sort -nr
fi

