#!/usr/bin/env bash

KODAS=0
PAVYKO=0
KLAIDA=0

#KAI STATUSAS TEISINGAS
./http.sh 200 >/dev/null || KODAS=$?

if [[ $KODAS -eq 0 ]]; then
	echo "200 patikra pavyko"
	PAVYKO=$((PAVYKO + 1))
else
	echo "200 patikra nepavyko"
	KLAIDA=$((KLAIDA + 1))
	exit 1
fi
#KAI NEVEIKIA
./http.sh 500 >/dev/null || KODAS=$?

if [[ $KODAS -eq 1 ]]; then
        echo "500 patikra pavyko"
        PAVYKO=$((PAVYKO + 1))
else
        echo "500 patikra nepavyko: kodas $KODAS"
        KLAIDA=$((KLAIDA + 1))
        exit 1
fi


echo "Pavyko: $PAVYKO is $((PAVYKO + KLAIDA))"
