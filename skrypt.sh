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

elif [ "$1" = "--help" ]; then

    echo "Dostępne opcje:"
    echo "--date         - wyświetla aktualną datę"
    echo "--logs         - tworzy 100 plików log"
    echo "--logs [liczba] - tworzy podaną liczbę plików log"
    echo "--help         - wyświetla pomoc"

fi