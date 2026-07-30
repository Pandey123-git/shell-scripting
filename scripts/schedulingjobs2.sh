#!/bin/bash

: << 'COMMENT'
* its safe to use full path to run a command because what if someone else has full access to the system
  he can replace the command or provide script of name similar to command but kept at different place.
  in that case running command using full path would be safe side.
* we use cron jobs to schedule our scripts to run at specified date and time.
* syntax - minutes hour day mont week(1 - 7) command : this is used inside to write cron job using cron tab command. 

* the command is the path of the script and also note the command should only have exact path of the script.

* crontab -e : this opens an editor to create a cron job
* sudo crontab -u bob -e : this opens the cron job for particular user to edit
COMMENT


logfile=job_results.log

/usr/bin/echo "The script ran at the following time: $(/usr/bin/date)" > $logfile



