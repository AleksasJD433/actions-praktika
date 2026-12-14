
s=./prekes.sh

PASS=0
FAIL=0
#pirma patikra
OUT=$("$s" Knyga Puodelis)
KODAS=$?

if [ "$OUT" == $'Produktas: Knyga.\nProduktas: Puodelis.' ] && [ $KODAS -eq 0 ]; then
	 echo "✅ Dvi prekes"
	 PASS=$((PASS + 1))
	else
	 echo "❌ isvestis nesutapo"
	 FAIL=$((FAIL + 1))
fi
#antra patikra
OUT=$("$s" 2>/dev/null)
KODAS=$?
if [ -z "$OUT" ] && [ $KODAS -eq 2 ]; then
         echo "✅ be argumentu stdout tuscias"
         PASS=$((PASS + 1))
        else
         echo "❌ be argumentu stdout nera tuscias"
         FAIL=$((FAIL + 1))
fi
#trecioji patikra
OUT=$("$s" 2>&1 >/dev/null)
KODAS=$?
if [ "$OUT" == $"Naudojimas: pateik bent viena preke" ] && [ $KODAS -eq 2 ]; then
	echo "✅ yra naudojimo instrukcija"
         PASS=$((PASS + 1))
        else
         echo "❌ nera instrukcijos"
         FAIL=$((FAIL + 1))
fi

#Pabaiga

echo "islaikyta $PASS / $((PASS + FAIL))"
if [ $FAIL -gt 0 ]; then
	exit 1
fi
