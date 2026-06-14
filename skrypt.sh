#!/bin/bash

if [ "$1" = "--date" ]; then
    date

elif [ "$1" = "--logs" ]; then

    LICZBA=100

    if [ ! -z "$2" ]; then
        LICZBA=$2
    fi

    for ((i=1; i<=LICZBA; i++))
    do
        PLIK="log$i.txt"

        echo "Nazwa pliku: $PLIK" > $PLIK
        echo "Utworzony przez: skrypt.sh" >> $PLIK
        echo "Data: $(date)" >> $PLIK
    done

fi