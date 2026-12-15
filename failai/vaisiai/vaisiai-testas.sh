
s=./vaisiai.sh

PASS=0
FAIL=0
OUT=$("$s" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
         echo "✅ Dvi prekes"
         PASS=$((PASS + 1))
        else
         echo "❌ isvestis nesutapo"
         FAIL=$((FAIL + 1))
	 exit 1
fi


OUT=$("$s" Obuolys)
KODAS=$?
if [ "$OUT" == $'Pasirinktas vaisius: Obuolys' ] && [ "$KODAS" -eq 0 ]; then
         echo "✅ Viena preke"
         PASS=$((PASS + 1))
        else
         echo "❌ isvestis nesutapo"
         FAIL=$((FAIL + 1))
         exit 1
fi

#Pabaiga

echo "islaikyta $PASS / $((PASS + FAIL))"
if [ $FAIL -gt 0 ]; then
        exit 1
fi

