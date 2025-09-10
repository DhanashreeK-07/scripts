#!/bin/bash

read -p "Enter a positive integer: " num

# Check if input is a positive integer
if ! [[ "$num" =~ ^[0-9]+$ ]] || [ "$num" -le 0 ]; then
    echo "Error: Please enter a positive integer greater than zero."
    exit 1
fi

fact=1
for (( i=1; i<=num; i++ ))
do
  fact=$((fact * i))
done

echo "Factorial of $num is: $fact"

