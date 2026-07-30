#!/bin/bash

: << 'COMMENT'
* while loops same in other programming languages it was working.
COMMENT

myvar=1

while [ $myvar -le 10 ]; do # -le stands for less then or equal
    echo $myvar
    myvar=$(( $myvar + 1 ))
    sleep 0.5
done

# when file exists it runs infinitely
while [ -f file.txt ]; do
    echo "The file exists as on $(date)."
    sleep 0.7
done
echo "The file doesnt exists as from $(date)."

# Process a file line by line
while read -r line; do
    echo "Processing: $line"
done < input.txt

: << 'NOTE'
When read reaches the end of a file (EOF):

If there IS a newline (\n) at the end:
read successfully extracts the text into $line and returns exit code 0 (Success). 
The while loop continues normally.

If there IS NO newline (\n) at the end:
read still stores that remaining text into $line, BUT because it hit the end of the 
file before seeing \n, it returns exit code 1 (Failure/EOF).
NOTE

while read -r line || [ -n "$line" ]; do
    echo "$line"
done < file.txt