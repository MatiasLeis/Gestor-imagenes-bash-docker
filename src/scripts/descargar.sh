#!/bin/bash

# Este script debe descargar una sola imagen desde internet en la carpeta actual.
# Puede recibir un argumento opcional indicando la clase de la imagen.
# El nombre del archivo deberá ser su suma de verificación y debe terminar en .jpg
# Asegúrese de devolver un valor de salida acorde a la situación.

# URL de la API que genera la imagen aleatoria.
IMAGE_URL="https://random-image-pepebigotes.vercel.app/api/random-image"
TARGET_DIR="$(pwd)" # Directorio destino.

# Asegurarse de que el directorio exista.
mkdir -p "$TARGET_DIR"

# Descargar la imagen y generar el nombre basado en su hash.
echo "Descargando imagen desde $IMAGE_URL..."

# Descargar la imagen, calcular su hash y guardarla directamente con el nombre basado en el hash
IMAGE_NAME=$(wget -qO- "$IMAGE_URL" | tee >(sha256sum | cut -d ' ' -f 1) | sha256sum | cut -d ' ' -f 1).jpg

# Descargar la imagen y guardarla con el nombre calculado
wget -q "$IMAGE_URL" -O "$TARGET_DIR/$IMAGE_NAME"

# Verificar si la descarga fue exitosa
if [ $? -eq 0 ]; then
  echo "Imagen descargada correctamente en: $TARGET_DIR/$IMAGE_NAME"
else
  echo "Error al descargar la imagen."
  exit 1
fi
