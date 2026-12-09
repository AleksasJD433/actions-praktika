#!/usr/bin/env bash

if [[ -d "$1" ]]; then

	echo "aplankalas yra"
	exit 0
else
	echo "aplankalo nera"
	exit 1
fi
