#!/bin/bash

ALUMNOS=$1
CONTADOR=0

if [[ ! -f "$ALUMNOS" ]]; then
    echo "Error: El archivo con la listad de alumnos no existe."
    exit 1
fi

# -r leemos texto plano sin interpretar caracteres especiales
while IFS="," read -r NOMBRES APELLIDOS; do

    ALUMNOSFORMAT=$(echo "$APELLIDOS" | tr -d ' ')
    
    NOMBREFORMAT=$(echo "$NOMBRES" | tr -d ' ')


    USER=$(echo "$ALUMNOSFORMAT.$NOMBREFORMAT" | tr '[:upper:]' '[:lower:]')
    PASS=$(echo "$ALUMNOSFORMAT"123 | tr '[:upper:]' '[:lower:]')
    # -m crea su carpeta ome
    sudo useradd -m "$USER"

    echo "$USER:$PASS" | sudo chpasswd

    CONTADOR=$[CONTADOR + 1]
done < "$ALUMNOS";

echo "Proceso terminado. Total de cuentas: $CONTADOR"