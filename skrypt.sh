#!/bin/bash

if [ "$1" = "--date" ] || [ "$1" = "-d" ]; then
    date

elif [ "$1" = "--logs" ] || [ "$1" = "-l" ]; then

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

elif [ "$1" = "--help" ] || [ "$1" = "-h" ]; then

   echo "Dostępne opcje:"
    echo "--date, -d          - wyświetla aktualną datę"
    echo "--logs, -l          - tworzy 100 plików log"
    echo "--logs [liczba]     - tworzy podaną liczbę plików log"
    echo "--help, -h          - wyświetla pomoc"

elif [ "$1" = "--init" ]; then

    git clone https://github.com/wasielak2100/Lab4_Git.git

    export PATH=$PATH:$(pwd)/Lab4_Git

    echo "Repozytorium sklonowane."
    echo "PATH zaktualizowany."



fi