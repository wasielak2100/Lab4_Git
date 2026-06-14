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

        echo "Nazwa pliku: $PLIK" > "$PLIK"
        echo "Utworzony przez: skrypt.sh" >> "$PLIK"
        echo "Data: $(date)" >> "$PLIK"
    done

elif [ "$1" = "--help" ] || [ "$1" = "-h" ]; then

    echo "Dostępne opcje:"
    echo "--date, -d          - wyświetla aktualną datę"
    echo "--logs, -l          - tworzy pliki log"
    echo "--logs [liczba]     - tworzy podaną liczbę plików log"
    echo "--help, -h          - wyświetla pomoc"
    echo "--init             - klonuje repozytorium"
    echo "--error, -e        - tworzy katalogi error"

elif [ "$1" = "--init" ]; then

    git clone https://github.com/wasielak2100/Lab4_Git.git

    export PATH=$PATH:$(pwd)/Lab4_Git

    echo "Repozytorium sklonowane."
    echo "PATH zaktualizowany."

elif [ "$1" = "--error" ] || [ "$1" = "-e" ]; then

    LICZBA=100

    if [ ! -z "$2" ]; then
        LICZBA=$2
    fi

    for ((i=1; i<=LICZBA; i++))
    do
        mkdir -p "error$i"

        echo "Nazwa pliku: error$i.txt" > "error$i/error$i.txt"
        echo "Utworzony przez: skrypt.sh" >> "error$i/error$i.txt"
        echo "Data: $(date)" >> "error$i/error$i.txt"
    done

else

    echo "Nieznana opcja. Użyj --help"

fi