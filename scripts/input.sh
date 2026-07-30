#!/bin/bash

# 1 way to take input
echo "Enter your name : "
read name

echo "Your name : $name"

# 2 way to take input
read -p "Enter your age : " age  # -p flag helps to prompt message along with taking input
echo "Your age : $age"

