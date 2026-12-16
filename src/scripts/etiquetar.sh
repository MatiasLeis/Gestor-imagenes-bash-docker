#!/bin/bash

# Este script trabaja sobre archivos de la carpeta actual que terminan en .jpg,
# clasificándolos usando YOLO:
#
# Debe crearse un archivo con el mismo nombre que la imagen, pero extensión .tag
# donde se guardan las etiquetas. Por ejemplo, un archivo .tag podría tener:
# 2 persons, 1 potted plant, 1 laptop, 2 books
#
# Asegúrese de devolver un valor de salida acorde a la situación.

IMAGEDIR="$(pwd)"  # Directorio donde están las imágenes

# Verificar si el directorio tiene imágenes .jpg
IMAGES=($IMAGEDIR/*.jpg)
if [ ${#IMAGES[@]} -eq 0 ]; then
    echo "No hay imágenes (.jpg) en el directorio $IMAGEDIR."
    exit 1
fi

# Verificar si YOLO está disponible
if ! command -v yolo &> /dev/null; then
    echo "YOLO no está instalado o no está en el PATH."
    exit 1
fi

# Buscar imágenes sin etiquetas (.tag)
echo "Buscando imágenes sin etiquetas..."
ETIQUETADAS=0  # Contador de imágenes procesadas

for IMAGE in "$IMAGEDIR"/*.jpg; do
    TAG_FILE="${IMAGE%.jpg}.tag"
    if [ ! -f "$TAG_FILE" ]; then
        echo "No se encontró etiqueta para: $IMAGE"
        
        # Clasificar la imagen usando YOLO
        echo "Clasificando la imagen: $IMAGE"
        # Ejecutar YOLO para predecir y capturar las etiquetas
        DETECTIONS=$(yolo predict source="$IMAGE" 2>/dev/null)
        if [ $? -ne 0 ]; then
            echo "Error al procesar la imagen: $IMAGE"
            exit 1
        fi

        # Extraer las etiquetas entre las dimensiones y el tiempo en ms
        ETIQUETAS=$(echo "$DETECTIONS" | grep -oP '\d+x\d+ \K.*(?=, \d+\.?\d*ms)')

        # Guardar las etiquetas en el archivo .tag
        echo "$ETIQUETAS" > "$TAG_FILE"
        echo "Etiquetas guardadas en: $TAG_FILE"
        
        # Aumentar el contador
        ETIQUETADAS=$((ETIQUETADAS + 1))
    fi
done

# Verificar si se procesaron imágenes
if [ $ETIQUETADAS -eq 0 ]; then
    echo "Todas las imágenes ya están etiquetadas."
else
    echo "Proceso de clasificación completo."
fi

exit 0
