#!/usr/bin/env bash

if [[ "$1" == "201" ]]; then
	echo "Paslauga veikia"
	exit 0
else
	echo "paslauiga neveikia"
	exit 1
fi
