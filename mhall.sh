#!/bin/bash

max=3
min=1
userchoice=0

# Filler Line
filler() {
	echo "\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/"
}

# Random prize door
prize=$(($RANDOM % (max - min + 1) + min))

# Intro
echo "You have 3 doors in front of you pick the one with the prize"

# Get user's choice
read input1
userchoice=$input1

# Func get new door
new_door() {
	open_door=$(($RANDOM % (max - min + 1) + min))
}

# Choose a door that isn't prize or user choice
new_door
while [[ $open_door == $prize ]] || [[ $open_door == $userchoice ]]; do
	new_door
done

# Announcment
echo -e "You have chosen door number $userchoice. Behind door number $open_door is NOTHING!"
filler

# Question
echo "Would you now line to switch your door? Enter 'y' for yes and 'n' for no."

# Get switch input
read input2

# Switch
totalsum=6
remaining_door=$(($totalsum - $userchoice - $open_door))

# Options
case $input2 in 
	'y')
		userchoice=$remaining_door
		echo -e "You have changed your answer to door number $userchoice."
		;;
	'n')
		echo -e "You have elected not to change your door, it remains as number $userchoice."
		;;
	*)
		echo "Your selection was invalid. Please start over."
		;;
esac
filler

# Winning Case
if [[ $userchoice == $prize ]]; then
	echo "Winner!! You have correctly chosen the prize."
	exit 4
else
	echo "We have a Looser! You did not choose the prize door."
	exit 8
fi

