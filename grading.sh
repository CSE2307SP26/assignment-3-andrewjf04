#!/bin/bash

EXPECTED_OUTPUT=$1
STUDENT_OUTPUT_FILE=$2

while read STUDENT_ID
do
    git clone https://github.com/CSE2307SP26/$STUDENT_ID.git
    cd $STUDENT_ID
    git checkout cipher
    git checkout `git rev-list -n 1 --before="2026-2-12 10:00" cipher`
    javac Cipher.java
    java Cipher
    if [[ -f $STUDENT_OUTPUT_FILE ]]
	then
		if [[ $(cat $STUDENT_OUTPUT_FILE) == $(cat ../$EXPECTED_OUTPUT) ]]
			then
					echo "$STUDENT_ID : 1"
			else
					echo "$STUDENT_ID : 0"
			fi	
	else
			echo "$STUDENT_ID : 0"
	fi
    cd ..
    rm -r $STUDENT_ID
done
