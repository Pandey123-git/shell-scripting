#!/bin/bash

: << 'COMMENT'
* ';' is called command separator used to run multiple commands separated using semi-colon.
* ';;' is called break statement works only in case statements, similar to one works in programming language.

* ';&' is used to execute next pattern's code without testing its condition. we can say this does fallthrough to next case.
* ';;&' tells the bash continue evaluating the remaining patterns in the case statement to see any other pattern also matches in the case statement.
COMMENT

# fisrt example of case statement
echo "What is your favorite Linux distribution?"

echo "1 - Arch"
echo "2 - CentOS"
echo "3 - Debian"
echo "4 - Mint"
echo "5 - Ubuntu"
echo "6 - Something else..."

read distro;

case $distro in
    1) echo "Arch is a rolling release.";;
    2) echo "CentOS is popular on servers.";;
    3) echo "Debian is a community distributions.";;
    4) echo "Mint is popular on desktops and laptops.";;
    5) echo "Ubuntu is popular on both servers and computers.";;
    6) echo "There are many distributions out there.";;
    *) echo "you didn't enter an appropriate choice."
esac

# modified way for first example
finished=0

while [ $finished -ne 1 ]; do
    echo "What is your favorite Linux distribution?"

    echo "1 - Arch"
    echo "2 - CentOS"
    echo "3 - Debian"
    echo "4 - Mint"
    echo "5 - Ubuntu"
    echo "6 - Something else..."
    echo "7 - Exit the script."

    read distro;

    case $distro in
        1) echo "Arch is a rolling release.";;
        2) echo "CentOS is popular on servers.";;
        3) echo "Debian is a community distributions.";;
        4) echo "Mint is popular on desktops and laptops.";;
        5) echo "Ubuntu is popular on both servers and computers.";;
        6) echo "There are many distributions out there.";;
        7) finished=1;;    # this will break the while loop
        *) echo "you didn't enter an appropriate choice."
    esac
done

# second example of case statement
read -p "Enter your first and last name : " first last
read -p "Now, enter your age ? " age

case $age in
    [0-9]) echo "eligible for voting"
        echo "your name : $first $last"
    ;;
    *) echo "not eligible for voting"
esac

# use of ';;&'
number=15

case "$number" in
    15)
        echo "Exact match for 15"
        ;;&  # <--- Resume checking subsequent patterns against $number
    [0-9]*)      # this pattern checks first number is positive from 0-9
        echo "It is a non-negative number"
        ;;&  # <--- Keep checking downstream patterns
    *5)
        echo "It ends in 5"
        ;;   # <--- Standard termination, exit case block
    *)
        echo "This won't print because *5 hit a standard ';;'"
        ;;
esac

# third way to use case statement
arr=("jaipur" "mumbai" "pune" "visakhapatnam")

count=0

while [ ${arr[count]} ]; do  # loop runs until it encounters null value in arr
    case ${arr[$count]} in
        "jaipur") echo "jaipur pincode 303012";;
        "mumbai") echo "mumbai pincode 505121";;
        "pune") echo "pune pincode 123211";;
        "visakhapatnam") echo "visakhapatnam pincode 983272"
    esac
    count=$(($count +1))
done

# alternative for third example
for city in "${arr[@]}"; do
    case $city in
        "jaipur") echo "jaipur pincode 303012" ;;
        "mumbai") echo "mumbai pincode 505121" ;;
        "pune") echo "pune pincode 123211" ;;
        "visakhapatnam") echo "visakhapatnam pincode 983272" ;;
    esac
done
