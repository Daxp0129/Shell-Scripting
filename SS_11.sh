#Write a script that monitors CPU and memory usage, logs the data to a file, and alerts if usage exceeds a specified threshold.

#Author : Dax Patel
#Created date: 28 Jan,2025
#File name: SS_11.sh


#get threshold values of cpu and memory from user
read -p "Enter the CPU usage threshold: " cputhrsld
read -p "Enter the memory usage threshold: " memthrsld
 
#check for empty values
if [[ -z "$cputhrsld" ]]; then
   echo "threshold value for cpu can't be empty"
   exit 1
elif [[ -z "$memthrsld" ]]; then
     echo "threshold value for memory can't be empty"
     exit 1
#check for negative and non-numeric value
elif ! [[ $cputhrsld =~ ^-?[0-9]+$ ]]; then
       echo "threshold value for cpu can't be non-numeric"
       exit 1
elif [[ $cputhrsld =~ ^-[0-9]+$ ]]; then
     echo "threshold value for cpu cant'be negative"
     exit 1
 
elif ! [[ $memthrsld =~ ^-?[0-9]+$ ]]; then
       echo "threshold value for memory cant'be non-numeric"
       exit 1
elif [[ $memthrsld =~ ^-[0-9]+$ ]]; then
     echo "threshold value for memory cant'be negative"
     exit 1
elif [[ $cputhrsld -gt 100 ]]; then
     echo "threshold value for cpu can not be beyond 100"
     exit 1
elif [[ $memthrsld -gt 100 ]]; then
     echo "threshold value for cpu can not be beyond 100"
     exit 1
fi


#Monitor CPU and Memory Usage 
cpu_use=$(top -bn1 | awk '/Cpu/ {print int($2)}')
mem_use=$(free -m | awk '/Mem/{print int($3)}')

#Compare Usage Against Thresholds
if [[ $cpu_use -gt $cputhrsld ]]; then
     echo "$  cpu usage is ${cpu_use}%.Exceeds threshold of ${cputhrsld}%. " 
elif [[ $mem_use -gt $memthrsld ]]; then
     echo "$  memory usage is ${mem_use}%.Exceeds threshold of ${memthrsld}%." 
else
     echo "Fair use of cpu and memory" | tee -a "$log_file"
fi
