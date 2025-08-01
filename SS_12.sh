#Write a script that generates a disk usage report for all mounted file systems and saves it to a file.

#Author : Dax Patel
#Created date: 28 Jan,2025
#File name: SS_12.sh


# Prompt user for the output file path
echo -n "Enter the output file to save the disk usage report: "
read output_file

# Validate input
if [ -z "$output_file" ]; then
    echo "Output file path cannot be empty."
    exit 1
fi


# Expand Any Variables in the Path
output_file=$(eval echo "$output_file")

# Get the directory of the output file
dir_path=$(dirname "$output_file")

# Check if the directory exists
if [ ! -d "$dir_path" ]; then
    echo "Invalid file path."
    exit 1
fi

# Generate disk usage report and save to the specified file
df -h > "$output_file"

if [ $? -eq 0 ]; then
    echo "Disk usage report generated and saved to $output_file."
else
    echo "Failed to generate the disk usage report."
    exit 1
fi

