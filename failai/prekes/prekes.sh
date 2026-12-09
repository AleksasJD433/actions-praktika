#!/usr/bin/env bash


if [ $# -eq 0 ]; then
	echo "Naudojimas: pateik bent viena preke"
	exit 2
fi

for preke in "$@"; do
	echo "Preke: $preke."
done
