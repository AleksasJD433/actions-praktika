#!/usr/bin/env bash

s=./failo-patikra.sh

PASS=0
FAIL=0

"$s" README.md > /dev/null
KODAS=$?

if [[ "$KODAS" -eq 0 ]]; then
	echo "✅ README.md rastas"
	PASS=$((PASS + 1))
else
	echo "❌ README.md turejo buti rastas"
	FAIL=$((FAIL + 1))
fi


"$s" nera.txt > /dev/null
KODAS=$?
if [[ "$KODAS" -eq 1 ]]; then
        echo "✅ neegzistuoja toks failas"
        PASS=$((PASS + 1))
else
	echo "❌ neegzistuojantis failas turejo grazinti 1"
        FAIL=$((FAIL + 1))
fi

echo "islaikyta $PASS/$((PASS + FAIL))"

if [[ $FAIL -eq 0 ]]; then
	exit 0
else
	exit 1
fi
