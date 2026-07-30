#!/bin/bash

: << 'COMMENT'
* we can schedule our scripts to run later, to this we need 'at' command.

* at 15:30 -f ./schedulingjobs.sh : this script runs at 15:30 time
* atq : this shows jobs gonna run and are present in queue.

* atrm 3 : this cancels the job by number 3.

* at 18:00 081626 -f ./schedulingjobs.sh : this runs the script at 18:00 dated 16/08/2026.

COMMENT

logfile=job_results.log

echo "The script ran at the following time: $(date)" > $logfile


