#!/bin/bash
if [ -n "$1" ]; then
	echo "Hello, $1!";
else
	echo "Usage: $0 <name>"
	exit 1;
fi
