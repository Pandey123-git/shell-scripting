#!/bin/bash

# very first line written is shebang line identifies the type of script
# bash regarded as shell in industry
# echo $SHELL -> tells which shell been currently used
# which bash  -> tells where our bash compiler lives

: << 'COMMENT'
Steps to implement script:
1. sudo chmod +x hello-world.sh -> this gives permission
2. ./hello-world.sh -> this runs the script
3. sh hello-world.sh -> this does the same thing running the script
* Then the executable files in green color.
COMMENT

# ls
# pwd

echo "Hello World!"

COMMAND=$(pwd)

echo "My current working directory" $COMMAND

