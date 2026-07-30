#!/bin/bash

: << 'ccc'
pattern1(){
    count=0

    while [ $count -le 7]; do
        echo 
        count=$(( $count +1 ))
    done
}

echo "1. Pattern 1"
echo "2. Pattern 2"
echo "3. Pattern 3"
echo "4. Pattern 4"
echo "5. Pattern 5"

read -p "Do you selected option? " opt

case $opt in
    1) pattern1 ;;&
    2) ;;&
    3) ;;&
    4) ;;&
    5) ;;&
    *) echo "Thank you $USER!"
esac
ccc


for i in {1..5}; do echo "*4"; done
