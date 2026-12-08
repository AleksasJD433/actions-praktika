#!/usr/bin/env bash


git status

read -p "Norite testi? (y/n)" atsakymas

if [ "$atsakymas" == "y" ]; then
	if [[ $# -eq 0 ]]; then
		read -p "Iveskite commit zinute:" zinute
	else
		zinute="$1"
	fi
	git add .
	git commit -m "$zinute"
	git push
else

exit 1

fi
