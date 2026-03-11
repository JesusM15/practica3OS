#!/bin/bash

fibonacci=(0 1)
n=20

echo "Calculando los primeros $n numeros fibonacci"

for (( i=2; i<n; i++ ))
do
    fibonacci[$i]=$(( ${fibonacci[$i-1]} + ${fibonacci[i -2]} ))
done

for (( i=0; i<n; i++ ))
do
    echo -n "${fibonacci[$i]} "
done
