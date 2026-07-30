#!/bin/bash

: << 'COMMENT'
* we use $ to prevent name collisions with the real command names.
* when we use double quotes "" then the echo tries to retrieve the value of variables marked with $.
* but when we use single quotes '' then the echo command interprets it as a string value even if marked with $.
* $() is called sub shell to run the commands in the background.
* to find out environment variables type -> printenv or env command in the terminal.
COMMENT

myname="Manish Kumar"
myage="21"

# if we add $ in front of word, declares it as variable to get value
echo "Hello, my name is $myname."
echo "I'm $myage years old."

# if we want to replace the word awesome using script
word="awesome"

echo "Linux is $word"
echo "Vediogames are $word"
echo "Sunny days are $word"

# we can capture the result of running commands
files=$(ls) # this is called sub shell to run the command in the background
now=$(date | cut -d' ' -f5)

echo "time -> $now"
echo $files
