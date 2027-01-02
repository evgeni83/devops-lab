#!/bin/bash

if [[ ! "$1" =~ ^[0-9]+$ ]]; then
	echo "Usage: $0 <number>"
	exit 1;
fi

if [[ "$1" -le 0 ]]; then
	echo "The number must be greater than zero"
	exit 1;
fi

for ((i=1; i<=$1; i++)); do
	echo "${i} -> $((i ** 2))"
done
