#!/bin/bash

S=./scripts/sveikas.sh
PASS=0
FAIL=0

echo "Testas: $S"

# 1. Su vienu vardu tikrinama
OUT=$("$S" Ona 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Sveiki, Ona\npasveikinta: 1' ] && [ $KODAS -eq 0 ]; then
 echo "✅ isvestis sutapo"
 PASS=$((PASS + 1))
else
 echo "❌ isvestis nesutapo"
 echo "Gauta (KODAS $KODAS): $OUT"
 FAIL=$((FAIL + 1))
fi

# 2. Be argumentu tikrinama
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ $KODAS -eq 2 ]; then
 echo "✅ Be argumento: stdout tuscias, kodas 2"
 PASS=$((PASS + 1))
else
 echo "❌ Be argumento: tiketasi tuscio stdout ir kodo 2"
 echo "Gauta (KODAS $KODAS): $OUT"
 FAIL=$((FAIL + 1))
fi

# 3. Instrukcija veikia
if ! printf '%s\n' "$OUT" | grep -q "Naudojimas"; then
	echo "✅ Instrukcija nepateko i stdout"
	PASS=$((PASS + 1))
else
	echo "❌ Instrukcija pateko i stdout"
 	echo "Gauta: $OUT"
 	FAIL=$((FAIL + 1))
fi

#Pabaiga
echo "islaikyta $PASS / $((PASS + FAIL))"

if [ $FAIL -gt 0 ]; then
        exit 1
fi
