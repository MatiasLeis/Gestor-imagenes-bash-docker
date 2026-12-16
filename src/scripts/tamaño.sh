#!/bin/bash
# Verifica el tamaño en KB de las imágenes.


# Calcula el tamaño total de todas las imágenes .jpg
TOTAL_SIZE=0
for IMAGE in *.jpg; do
    SIZE=$(stat -c%s "$IMAGE")
    TOTAL_SIZE=$((TOTAL_SIZE + SIZE))
done

echo "Tamaño total de las imágenes: $((TOTAL_SIZE / 1024)) KB"
exit 0
