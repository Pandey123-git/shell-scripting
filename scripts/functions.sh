#!/bin/bash

: << 'COMMENT'
* a function is a tool used to block code in parenthesis to make it reusable.
COMMENT

package=/etc/os-release
logfile=updater.log
errorlog=updater_errors.log

check_exit_status() {

    if [ $? -ne 0 ]; then
        echo "An error occured, please check the $errorlog file"
    fi

}

if grep -q "Ubuntu" $package || grep -q "Debian" $package; then
    sudo apt update 1>$logfile 2>$errorlog

    check_exit_status

    sudo apt dist-upgrade -y 1>$logfile 2>$errorlog

    check_exit_status
fi




