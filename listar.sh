#!/usr/bin/env bash
# Muestra los archivos visibles de un directorio con sus datos de GNU stat.
if (( $# != 1 )); then
    printf 'Uso: %s DIRECTORIO\n' "$0" >&2
    exit 2
fi

directorio=$1
if [[ ! -d $directorio || ! -r $directorio || ! -x $directorio ]]; then
    printf 'No se puede listar el directorio: %s\n' "$directorio" >&2
    exit 1
fi

# En un directorio vacío, el patrón se expande a una lista vacía.
shopt -s nullglob
printf '%-10s %5s %-12s %-12s %12s %-16s %s\n' \
    PERMISOS ENL USUARIO GRUPO BYTES MODIFICACIÓN NOMBRE

estado=0
for ruta in "$directorio"/*; do
    if datos=$(stat -c '%A %5h %-12U %-12G %12s %.16y' -- "$ruta"); then
        printf '%s %s\n' "$datos" "${ruta##*/}"
    else
        estado=1
    fi
done
exit "$estado"
