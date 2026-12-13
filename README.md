# Actividad 15 — Listado de directorios

[`listar.sh`](./listar.sh) recibe la ruta de un directorio y muestra sus archivos y subdirectorios visibles en un formato similar a `ls -l`. Obtiene los datos con GNU `stat`, sin ejecutar `ls` ni llamar a `system()`.

## Ejecución

Se requiere Bash y GNU `stat`, incluido en GNU Coreutils. Desde la carpeta del proyecto, ejecuta el siguiente comando para listar la carpeta `pruebas`.

```bash
bash listar.sh ./pruebas
```

También puedes darle permiso de ejecución una vez y llamarlo directamente. Usa comillas si la ruta contiene espacios.

```bash
chmod +x listar.sh
./listar.sh .
./listar.sh /home
./listar.sh "Mis documentos"
```

## Cómo leer la salida

Ejemplo ilustrativo de un directorio con un archivo y una subcarpeta.

```text
PERMISOS     ENL USUARIO      GRUPO               BYTES MODIFICACIÓN     NOMBRE
-rw-r--r--     1 ana          alumnos                125 2026-05-10 09:30 notas.txt
drwxr-xr-x     2 ana          alumnos               4096 2026-05-10 10:15 tareas
```

| Columna | Significado |
| --- | --- |
| PERMISOS | El primer carácter indica el tipo de entrada (`-` para archivo regular, `d` para directorio y `l` para enlace simbólico). Los tres bloques siguientes muestran los permisos del propietario, del grupo y de los demás usuarios. |
| ENL | Número de enlaces físicos a la entrada. |
| USUARIO | Propietario de la entrada. |
| GRUPO | Grupo al que pertenece la entrada. |
| BYTES | Tamaño en bytes. Para un directorio, corresponde a la estructura del propio directorio y excluye la suma de los tamaños de sus archivos. |
| MODIFICACIÓN | Fecha y hora de la última modificación, con precisión de minutos. |
| NOMBRE | Nombre de la entrada sin la ruta del directorio padre. |

En el ejemplo, `-rw-r--r--` indica que Ana puede leer y modificar `notas.txt`. El grupo y los demás usuarios solo pueden leerlo. La letra `x` permite ejecutar un archivo o atravesar un directorio.

## Funcionamiento del script

1. Comprueba que recibió exactamente un argumento y guarda la ruta de `$1` en la variable `directorio`.
2. Verifica que la ruta sea un directorio (`-d`) y que el usuario tenga permisos de lectura (`-r`) y acceso (`-x`).
3. Imprime el encabezado con `printf`. El ciclo `for` recorre las entradas que coinciden con `"$directorio"/*`. Omite los nombres que comienzan con punto y no entra en los subdirectorios. Gracias a `nullglob`, si no hay entradas visibles, solo aparece el encabezado.
4. Para cada entrada, `stat -c` obtiene los datos en el formato indicado. La expresión `${ruta##*/}` elimina la parte de la ruta anterior al nombre y `printf` imprime la fila.
5. Si falla una consulta a `stat`, el programa continúa con las demás entradas y devuelve un código de error al terminar.

## Códigos de salida

| Código | Resultado |
| --- | --- |
| `0` | El listado se completó, incluso si el directorio estaba vacío. |
| `1` | La ruta no corresponde a un directorio accesible o falló alguna consulta a `stat`. |
| `2` | Faltó el argumento o se proporcionó más de uno. El programa muestra cómo usarlo. |

Para consultar el código de salida, ejecuta `echo $?` inmediatamente después del script.
