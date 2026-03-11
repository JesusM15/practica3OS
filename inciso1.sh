#!/bin/bash

DIRECTION=$1

if [[ -n "$DIRECTION" ]]; then
    # si si se paso un argumento.
    if [[ -d "$DIRECTION" ]]; then
        echo "La direccion es un directorio."
    elif [[ -f "$DIRECTION" ]]; then # si es un archivo regular.
        echo "La direccion escrita es un archivo."
    elif [[ -e "$DIRECTION" ]]; then # si existe, en general cualquier cosa
        echo "Es otra cosa"
    else
        echo "La direccion no existe."
    fi

else 
    echo "Este programa necesita 1 argumento.";
fi