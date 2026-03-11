#!/bin/bash

NUM_A=$1
NUM_B=$2

if [[ $# -eq 2 ]]; then 
    SUMA=$(echo "scale=2; $NUM_A + $NUM_B" | bc)
    RESTA=$(echo "scale=2; $NUM_A - $NUM_B" | bc)
    MULTIPLICACION=$(echo "scale=2; $NUM_A * $NUM_B" | bc)
    DIVISION=$(echo "scale=2; $NUM_A / $NUM_B" | bc)

    echo "$NUM_A + $NUM_B = $SUMA"
    echo "$NUM_A - $NUM_B = $RESTA"
    echo "$NUM_A * $NUM_B = $MULTIPLICACION"
    echo "$NUM_A / $NUM_B = $DIVISION"

    if [ $(echo "$NUM_A > $NUM_B" | bc) -eq 1 ]; then
        echo "El numero $NUM_A es mayor que $NUM_B"
    elif [ $(echo "$NUM_A < $NUM_B" | bc) -eq 1 ]; then
        echo "El numero $NUM_B es mayor que $NUM_A"
    else 
        echo "Los numeros $NUM_A y $NUM_B son iguales"
    fi
else 
    echo "Se esperan recibir 2 argumentos."
fi