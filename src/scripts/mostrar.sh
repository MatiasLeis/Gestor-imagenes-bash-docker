#!/bin/bash
# Este script es un programa interactivo que no recibe argumentos.
# Debe preguntarle al usuario que etiqueta desea buscar y mostrar por
# pantalla todas las imágenes que tengan esa etiqueta.

# Directorio donde buscar los archivos .tag
IMAGEDIR="$(pwd)"  # Directorio actual

# Verificar si hay archivos .tag en el directorio
TAG_FILES=($IMAGEDIR/*.tag)
if [ ${#TAG_FILES[@]} -eq 0 ]; then
    echo "No hay archivos .tag en el directorio $IMAGEDIR."
    exit 1
fi

# Pedir al usuario que ingrese la etiqueta a buscar
read -p "Ingrese la etiqueta que desea buscar: " SEARCH_LABEL

# Buscar las imágenes que contienen la etiqueta (sin distinguir mayúsculas y minúsculas)
FOUND_IMAGES=()
for TAG_FILE in "${TAG_FILES[@]}"; do
    # Leer el contenido del archivo .tag
    TAG_CONTENT=$(cat "$TAG_FILE")
    if echo "$TAG_CONTENT" | grep -i -q "$SEARCH_LABEL"; then
        # Extraer el nombre de la imagen original del archivo .tag
        IMAGE_NAME=$(basename "$TAG_FILE" .tag)
        FOUND_IMAGES+=("$IMAGE_NAME.jpg")
    fi
done

# Mostrar los resultados
if [ ${#FOUND_IMAGES[@]} -eq 0 ]; then
    echo "No se encontraron imágenes con la etiqueta: $SEARCH_LABEL"
else
    echo "Imágenes con la etiqueta '$SEARCH_LABEL':"
    for IMAGE in "${FOUND_IMAGES[@]}"; do
        echo "$IMAGE"
    done
fi

exit 0
