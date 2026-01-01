#!/bin/sh
# Print a greeting for the given name.
greet() {
	name=$1
	if [ -z "$name" ]; then
		name=stranger
	else
		first=$(printf '%s' "$name" | cut -c 1 | tr '[:lower:]' '[:upper:]')
		name=$first$(printf '%s' "$name" | cut -c 2-)
	fi
	printf 'Hello, %s!\n' "$name"
}
