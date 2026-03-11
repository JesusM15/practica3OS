#!/bin/bash

ORIGIN=$1
DESTINY=$2


#validaciones para antes de comenzar a copiar.
if [[ $# -ne 2 ]]; then
    echo "Se esperaban 2 argumentos [origen] [destino]"
    exit 1
fi 

if [[ ! -d "$ORIGIN" ]]; then
    echo "Error: El directorio de origen no existe."
    exit 1
fi

if [[ ! -d "$DESTINY" ]]; then
    # para el destino no seremos estrictos si no existe lo creamos.
    mkdir -p "$DESTINY" # -p crea directorios padres necesarios si no existe.
fi

# -r para carpetas 
cp -r "$ORIGIN"/* "$DESTINY"

FECHA_HOY=$(date +"%d/%m/%Y %H:%M:%S")
TOTAL_ARCHIVOS=$(find "$DESTINY" -type f | wc -l) #| pipe pasa la salida de un comando como entrada al siguiente
# ls -1 fuerza un archivo por linea y wc cuenta lineas.

echo "Fecha de respaldo: $FECHA_HOY" > "$DESTINY/README"
echo "Total de archivos respaldados: $TOTAL_ARCHIVOS" >> "$DESTINY/README" 

