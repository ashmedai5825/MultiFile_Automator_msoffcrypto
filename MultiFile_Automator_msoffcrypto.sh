#!/bin/bash

# Path to the folder with the original files
CARPETA_ORIGEN="/home/user/example/"

# Password you will use to decrypt
CLAVE="ex4mpl3"

# Go through all the .xlsx files in the folder
for archivo in "$CARPETA_ORIGEN"/*.xlsx; do
    # Check if the file exists (in case there are no .xlsx files in the folder)
    [ -e "$archivo" ] || continue

    # Get the base name of the file without the path
    nombre_base=$(basename "$archivo" .xlsx)

    # Name of the new file (add 'decrypted' before the extension, optional)
    nuevo_nombre="${nombre_base}_decrypted.xlsx"

    # Run msoffcrypto-tool
    echo "Procesando: $archivo → $nuevo_nombre"
    msoffcrypto-tool "$archivo" "$nuevo_nombre" -p "$CLAVE"
done
