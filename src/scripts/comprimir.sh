#!/bin/bash

# Este script comprime todo el contenido de la carpeta actual y además, genera
# una suma de verificación del archivo resultante en un archivo separado.

# Directorio donde buscar los archivos .jpg
IMAGEDIR="$(pwd)"

# Verificar si hay archivos .jpg en el directorio
IMAGES=($IMAGEDIR/*.jpg)
if [ ${#IMAGES[@]} -eq 0 ]; then
    echo "No hay imágenes (.jpg) en el directorio $IMAGEDIR."
    exit 1
fi

# Nombre del archivo comprimido
ARCHIVO_COMPRIMIDO="imagenes_comprimidas.tar.gz"

# Comprimir todas las imágenes .jpg en un solo archivo .tar.gz
echo "Comprobando imágenes y comprimiendo..."
tar -czf "$ARCHIVO_COMPRIMIDO" *.jpg

# Verificar si la compresión fue exitosa
if [ $? -eq 0 ]; then
    echo "Compresión exitosa. Archivo creado: $ARCHIVO_COMPRIMIDO"
else
    echo "Error al comprimir las imágenes."
    exit 1
fi

# Generar la suma de verificación SHA256 del archivo comprimido
sha256sum "$ARCHIVO_COMPRIMIDO" > "$ARCHIVO_COMPRIMIDO.sha256sum"

# Verificar si la suma de verificación se generó correctamente
if [ $? -eq 0 ]; then
    echo "Suma de verificación generada: $ARCHIVO_COMPRIMIDO.sha256sum"
else
    echo "Error al generar la suma de verificación."
    exit 1
fi

echo "Proceso completado."
exit 0
