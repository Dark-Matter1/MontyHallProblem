#! /bin/bash

# Argument Check
if [[ "$#" -eq 0 ]]; then
	echo "Please provide a number of runs."
	exit 2
elif [[ "$#" -gt 2 ]]; then
	echo "Too many arguments provided, run it again"
	exit 3
elif [[ "$#" -eq 2 ]]; then
	response=$2
elif [[ "$#" -eq 1 ]]; then
	response='y'
fi

# Argument Set
runs=$1

outputfile="win.loss.txt"

if [[ -e "$outputfile" ]]; then
	rm $outputfile
fi

# Loop $runs times
for (( i=0; i<$runs; i++)); do

	# Get random number to start
	rand=$(($RANDOM % (1 - 3) + 1))

	# Run the program
	echo -e "$rand\n$response" | ./mhall.sh >/dev/null

	# Collect output
	echo $? >> $outputfile
done

# Final Output
echo "_____________________________________________________________________________"

# Count wins
wins=$(grep -c "4" $outputfile)

# Count losses
losses=$(grep -c "8" $outputfile)

echo "Final Tally: Total wins - $wins and total losses - $losses"

# Calculate Percentages
p1=$(echo "scale=2; ($wins / $runs) * 100" | bc)
p2=$(echo "scale=2; ($losses / $runs) * 100" | bc)

echo "A $p1 win rate and a $p2 loss rate"
