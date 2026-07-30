#!/bin/bash

: << 'COMMENT'
* when we run any command in the terminal the output we get is standard output.
* then when we get error in the terminal is known standard error.
* the 3 data streams are :
  1. standard output -> 1
  2. standard error -> 2
  3. standard input -> 0

* find /etc -type f 2> /dev/null : here the errors are send to /dev/null which known to be black hole.

* find /etc -type f > /dev/null : this sends the standard output to /dev/null showing only standard errors.
* find /etc -type f 1> /dev/null : only shows standard erros sending standard output to dev/null.

* find /etc -type f &> file.txt : '&' represents both the standard output and errors stored inside the file.txt .

* find /etc -type f 1>find_results.txt 2>find_errors.txt
COMMENT

# example how to handle standard outputs and errors
package=/etc/os-release
logfile=updater.log
errorlog=updater_errors.log


if grep -q "Ubuntu" $package || grep -q "Debian" $package; then
    sudo apt update 1>$logfile 2>$errorlog

    if [ $? -ne 0 ]; then
        echo "An error occured, please check the $errorlog file"
    fi

    sudo apt dist-upgrade -y 1>$logfile 2>$errorlog

    if [ $? -ne 0 ]; then
        echo "An error occured, please check the $errorlog file"
    fi
fi


# example of standard input
echo "Please enter your name: "
read myname  # read is an example of standard input

echo "Your name is: $myname"


