# Gestor y Clasificador Automatizado de Imágenes (Bash + Docker + YOLOv8)

Aplicación de línea de comandos (CLI) modular desarrollada en **Bash** y empaquetada en **Docker** para automatizar la descarga, detección de objetos mediante inteligencia artificial (**YOLOv8**), búsqueda por etiquetas y empaquetado de imágenes con validación de integridad.

Proyecto desarrollado como Trabajo Práctico Integrador para la materia **Entorno de Programación** — *Tecnicatura Universitaria en Inteligencia Artificial (UNR)*.

---

## Características principales

* **Descarga automatizada con nombres únicos:** Obtiene imágenes desde una API externa y utiliza tuberías (`tee` + `sha256sum`) para nombrar cada archivo `.jpg` según su hash SHA-256, evitando colisiones y duplicados.
* **Detección de objetos con IA (YOLOv8):** Procesa el lote de imágenes mediante `yolo predict`, extrae las clases detectadas con expresiones regulares (`grep -oP`) y genera un archivo de metadatos `.tag` por cada imagen.
* **Búsqueda y filtrado por etiquetas:** Permite consultar qué imágenes contienen un objeto específico mediante búsqueda insensible a mayúsculas (`grep -i`).
* **Empaquetado y verificación de integridad:** Comprime las imágenes en un archivo `.tar.gz` y genera su firma criptográfica `.sha256sum`.
* **Validación de entorno:** Verifica automáticamente si la ejecución ocurre dentro de un contenedor Docker (`/.dockerenv`), comprueba conectividad a internet mediante ICMP (`ping`) y valida permisos y rutas dinámicas con `readlink -f`.

---

## Arquitectura del proyecto

    ├── Dockerfile                 # Definición de la imagen del contenedor y dependencias
    ├── README.md                  # Documentación del proyecto
    ├── docs/
    │   └── enunciado.md           # Consigna original del trabajo práctico
    ├── imagenes/                  # Directorio de trabajo para imágenes (.jpg) y etiquetas (.tag)
    ├── models/                    # Directorio para los pesos del modelo YOLOv8 (yolov8l.pt)
    └── src/
        ├── main.sh                # Punto de entrada y menú interactivo principal
        ├── menu/
        │   ├── checks.sh          # Verificación de entorno Docker y acceso al directorio de imágenes
        │   ├── configuracion.sh   # Definición y exportación de variables globales (SOURCEDIR, IMAGESDIR, COOLDOWN)
        │   ├── descargar.sh       # Interfaz de usuario para solicitar cantidad y clase de imágenes
        │   ├── info.sh            # Diagnóstico del sistema, rutas activas, usuario y hostname
        │   └── listar.sh          # Listado clasificado de imágenes, archivos comprimidos y etiquetas
        └── scripts/
            ├── comprimir.sh       # Empaquetado en .tar.gz y generación de checksum SHA-256
            ├── descargar.sh       # Descarga vía wget y nombrado dinámico mediante hash SHA-256
            ├── etiquetar.sh       # Inferencia con YOLOv8 y generación de archivos .tag
            ├── internet.sh        # Verificación de conectividad de red
            ├── mostrar.sh         # Búsqueda de imágenes por etiqueta detectada
            └── tamaño.sh          # Cálculo del almacenamiento total ocupado en KB

---

## Requisitos y ejecución

### Nota sobre el modelo YOLOv8
Por límites de tamaño en repositorios estándar, los pesos del modelo (`yolov8l.pt`, ~87 MB) no están incluidos en el historial de Git. Antes de ejecutar el etiquetado, descarga `yolov8l.pt` desde [Ultralytics](https://github.com/ultralytics/assets/releases) y colócalo dentro de la carpeta `models/`.

### Ejecución con Docker (recomendado)

1. **Construir la imagen:**

    docker build -t gestor-imagenes-yolo .

2. **Ejecutar el contenedor montando los volúmenes de imágenes y modelos:**

    docker run -it --rm -v "$(pwd)/imagenes:/app/imagenes" -v "$(pwd)/models:/app/models" gestor-imagenes-yolo

### Ejecución local (Linux / Bash)

Asegúrate de tener instalados `wget`, `tar`, `coreutils` (`sha256sum`, `stat`) y `ultralytics` (`yolo` en el `PATH`):

    chmod +x src/main.sh src/menu/*.sh src/scripts/*.sh
    ./src/main.sh

---

## Tecnologías utilizadas

* **Scripting & CLI:** GNU Bash, `grep` (PCRE), `tar`, `wget`, `tput`, `sha256sum`, `stat`
* **Contenedores:** Docker
* **Visión por Computadora:** Ultralytics YOLOv8
