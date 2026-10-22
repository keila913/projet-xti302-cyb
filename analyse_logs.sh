#!/bin/bash

SEUIL=10

echo "===== CONNEXIONS REUSSIES ====="
journalctl -u ssh | grep "Accepted"

echo
echo "===== COMPTES VISES ====="
journalctl -u ssh | grep "Failed" | awk '{print $(NF-5)}' | sort | uniq -c

echo
echo "===== ECHECS PAR IP ====="
journalctl -u ssh | grep "Failed" | awk '{print $(NF-3)}' | sort | uniq -c

ECHECS=$(journalctl -u ssh | grep -c "Failed")

echo
echo "Nombre d'echecs : $ECHECS"

if [ "$ECHECS" -gt "$SEUIL" ]
then
    exit 1
else
    exit 0
fi
