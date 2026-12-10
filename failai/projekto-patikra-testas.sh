#!/usr/bin/env bash

s=./projekto-patikra.sh

PASS=0
FAIL=0

"$s" projektas config.txt README.md > /dev/null
KODAS=$?

if [[ "$KODAS" -eq 0 ]]; then
        echo "✅ failo ir aplankas patikrinimas sekmingas"
        PASS=$((PASS + 1))
else
        echo "❌ failo ir aplanko patikrinimas nesekmingas"
        FAIL=$((FAIL + 1))
fi


"$s" nera config.txt README.md > /dev/null
KODAS=$?
if [[ "$KODAS" -eq 1 ]]; then
        echo "✅ neegzistuojancio aplanko patikra veikia"
        PASS=$((PASS + 1))
else
        echo "❌ neegzistuojancio aplanko patikra neveikia"
        FAIL=$((FAIL + 1))
fi

OUT=$("$s" projekta 2>&1)
if [[ "$OUT" == Naudojimas* ]]; then
        echo "✅ naudojimas veikia"
        PASS=$((PASS + 1))
else
        echo "❌ naudojimas neegzistuoja"
        FAIL=$((FAIL + 1))
fi



echo "islaikyta $PASS/$((PASS + FAIL))"

if [[ $FAIL -eq 0 ]]; then
        exit 0
else
        exit 1
fi

