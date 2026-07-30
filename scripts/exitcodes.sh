#!/bin/bash

: << 'COMMENT'
* commands when executed generates exit codes which determines whether it successfully executes or not.
* when a command executes an exit code is generated which can be known by typing 'echo $?'
* exit code 0 represents successful and any other number represents failure.
* 
COMMENT

package=htop

sudo apt install $package

echo "The exit code for the package install if: $?" # after installation we will get exit code 0

if [ $? -eq 0 ]; then
    echo "The installation of $package was successful."
    echo "The new command is available here: "
    which $package
else
    echo "$package failed to install"
fi

# this command tool doesnt exist so exit code will be something else instead of 0
package2=notexist

sudo apt install $package2 >> package_install_results.log

if [ $? -eq 0 ]; then
    echo "The installation of $package2 was successful."
    echo "The new command is available here: "
    which $package2
else
    echo "$package2 failed to install"
fi

# we can use exit code to see presence of directory
directory=/etc

if [ -d $directory ]; then
    STATUS=$?
    echo "The directory $directory exists" # so even if directory exists echo command executes giving exit code 0
else
    STATUS=$?
    echo "The directory $directory doesnt exists" # same goes here because echo statement executes giving exit code 0
fi
echo "The exit code for this script is $?" # thats why we got 0 exit code
echo "STATUS : $STATUS"

# solution for upper script
echo "Hello World!"
exit 1 # this is custom exit code given and also our script ends here




