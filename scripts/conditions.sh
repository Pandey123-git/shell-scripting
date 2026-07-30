#!/bin/bash

: << 'COMMENT'
* 'which' command helps to know the binaries of the command or software.

* we use brackets to run test commands, but we 'command' in if to run command in if and check presence of it.
* POSIX stands for Portable Operating System Interface.
* POSIX was established so that a standard rule was was made that software written on one OS runs on other OS as well.
* for example if an command was executable on UNIX, and if its POSIX eligible then this same commad works on
  LINUX, MAC as well.

------------------------------------------------------------------------------------------------
SYNTAX            TYPE                USED FOR 
1. [ ]        POSIX COMMAND     * this is an alias of test command.
                                * works for all unix/linux shells
                                * used for string comparison, checking files, and simple integer
                                  tests.
2. [[ ]]      Bash Keyword      * modern version of [ ], but also support regular expressions,
                                  and doesnt break on unquoted variables with spaces.
3. (( ))      Bash Keyword      * this is used for math and integer calculations, means
                                 we can compare values using logical operators and comparison
                                 operators.
                                * only compatible for bash, ksh, zsh.
4. ( )        Subshell          * subshell execution, in this we can execute commands
                                 as command executes successfully it returns exit code 0
                                 if fails then with exit code 1 the else block executes.
                                * the command running in subshell is a child process.
                                * compatibile universal posix feature.
-------------------------------------------------------------------------------------------------
COMMENT

mynum=400

# simple if statement
if [ $mynum -eq 200 ]
then
    echo "The condition is true."
fi

if [ $mynum -eq 300 ]
then
    echo "The variable does not equal 200."
fi

# if-else statement
if [ $mynum -eq 200 ]
then
    echo "The condition is true."
else
    echo "The variable does not equal 200."
fi


if [ ! $mynum -eq 200 ] # by adding '!' this condition becomes reverse
then
    echo "The condition is true"
else
    echo "The condition is not true"
fi

# to check presence of file
if [ -f file.txt ]; then # -f to check presence of file
    echo "file found"
else
    echo "file not found"
fi

# to check presence of directory
if [ -d files ]; then # -d for directory presence
    echo "directory found"
else 
    echo "directory not found"
fi

# to check presence of command
command=/usr/bin/htop # or it can be command=htop

if [ -f $command ]; then
    echo "$command found"
    $command
else
    echo "$command not install, install it"
    sudo apt update && sudo apt install -y htop
fi

command2=htop # 2 way to check presence of command

# command -v : used to check presence of the command used by looking at its binaries
# also we can run command using it example - command ls , will work similar to ls.
# so when we use brackets bash assumes that we use test command.
if command -v $command2; then
echo "$command found"
    $command
else
    echo "$command not install, install it"
    sudo apt update && sudo apt install -y htop
fi

# if elif else statements
num=12

if [ $num -eq 7 ]; then
    echo "number is 7"
elif [ $num -eq 11 ]; then
    echo "number is 11"
else
    echo "different number given"
fi



