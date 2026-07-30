#!/bin/bash

: << 'COMMENT'
* when we are inside the nano script and press Ctrl + Z then we created an foreground process.
* this foreground process can be accessed using command 'fg'.

* an argument is declared when we run the script rather then within the script itself.

COMMENT

# echo "You entered the argument: $1, $2, $3 and $4" # $1 is actually a variable

# ls -l $1

lines=$(ls -lh $1 | wc -l)

if [ $# -ne 1 ]  # '$#' represents the number of arguments passed by user during running script.
then
    echo "This script requires exactly one directory path passed to it."
    echo "Please try again."
    exit 1
fi

echo "You have $(($lines-1)) objects in the $1 directory."

