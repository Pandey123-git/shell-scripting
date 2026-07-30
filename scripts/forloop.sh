#!/bin/bash

: << 'COMMENT'
* for loop worked similar to while loop but steps are defined by user.
COMMENT

# 1 way to write any for loop
for current_number in 1 2 3 4 5 6 7 8 9 10
do
    echo $current_number
    sleep 1
done

echo "This is outside of the for loop."

# 2 way to write for loop
for number in {1..10}
do
    echo $number
    sleep 0.5
done

# 3 way to use for loop to iterate values from an array
arr=("manish" "rajnish" "sahil" "sachin" "sohan")
for name in ${arr[@]}
do
    echo $name
    sleep 0.5
done


: << 'LOOP'
# 4 way where it will search for log files and create zip files from them
for file in logfiles/*.log
do
    tar -czvf $file.tar.gz $file   # creates zip files
done

LOOP

