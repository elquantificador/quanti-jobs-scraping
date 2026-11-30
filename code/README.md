# Código

## Propósito

Todo el código que produce los resultados del artículo, en el orden en que
lo corre `MASTER.R`.

## Contenido

- `cleaning/`: construcción de la muestra a partir de los cortes crudos.
- `analysis/`: tablas, figuras y objetos resumen.
- `setup/`: herramientas fuera del pipeline (estilo y lint).

## Convención de nombres

`NN_verbo_descripcion.R`, con el número de orden de ejecución.

## Dependencias

Los scripts no instalan paquetes: usan `library()` al inicio.
