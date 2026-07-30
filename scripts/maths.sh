#!/bin/bash

: << 'COMMENT'
* to run mathematical operations we use expr.
* for example -> expr 10 + 40 , will result 50 if run in terminal.
* '*' works as wildcard so we handle multiplication in a different way.
* for multiplication we use \* -> expr 400 \* 5 results 500

* $() used for command execution and $(()) used for arithimetic operations or mathematical operations
* and also $(()) doesnt require the need of expr command.
COMMENT


add=$(expr 10 + 30)
sub=$(expr 10 - 30)
div=$(expr 10 / 2)
mul=$(expr 10 \* 2)
pow=$((2 ** 2))

echo "addition : $add"
echo "subtraction : $sub"
echo "division : $div"
echo "multiplication : $mul"
echo "power : $pow"

echo "2^2" | bc # here bc stands for basic calculator which helps for mathematical operations

num1=7
num2=798

echo ""
