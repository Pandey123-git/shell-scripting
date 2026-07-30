#!/bin/bash

: << 'COMMENT'
* so using touch command if the file exists then it will update the modification time, or it will create it in absence of it.

* Note: Be sure to send your backups to another location. In this example, everything is underneath the home directory. Incrementals
        may get deleted. Just test it thorougly, and it should be useful.
COMMENT

# Check to make sure the user has entered exactly two arguments.
if [ $# -ne 2 ]; then
    echo "Usage: backup.sh <source_directory> <target_directory>"
    echo "Please try again."
    exit 1
fi

# Check to see if rsync is installed.
if ! command -v rsync > /dev/null 2>&1; then  # if the command is not installed then this becomes false but because of '!' this becomes true
    echo "This script requires rsync to be installed."
    echo "Please use your distribution's package manager to install it and try again."
    exit 2
fi

# Capture the current date, and store it in the format YYYY-MM-D
current_date=$(date +%Y-%m-%d)   # this will try to match the format YYYY-MM-D

# --dry-run will play an simulation for backup, so remove this when this script ready for production use.
rsync_options="-avb --backup-dir $2/$current_date --delete"

$(which rsync) $rsync_options $1 $2/current >> backup_$current_date.log


