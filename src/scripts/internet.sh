#!/bin/bash

# Este script simplemente debe chequear que haya conexión a internet.
# Asegúrese de retornar un valor de salida acorde a la situación.
# Puede que necesite modificar el archivo Dockerfile

# Hacer ping a google.com y redirigir la salida para no mostrarla
ping -c 1 google.com &> /dev/null

# Evalua el código de salida del comando anterior ($?)
if [ $? -eq 0 ]; then
    echo "Conexión a internet: Correcta"
else
    echo "Conexión a internet: Fallida"
fi

