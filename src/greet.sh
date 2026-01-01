#!/bin/sh
# Print a greeting for the given name.
greet() {
	if [ -z "$1" ]; then
		echo "Hello, stranger!"
		return
	fi
	first="$(printf '%s' "$1" | cut -c1 | tr '[:lower:]' '[:upper:]')"
	rest="$(printf '%s' "$1" | cut -c2-)"
	echo "Hello, ${first}${rest}!"
}
