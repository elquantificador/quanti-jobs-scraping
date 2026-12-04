# Analysis

## Purpose
Genera los resultados descriptivos y los artefactos que alimentan el articulo.

## Contents
- `01_describe_market_tools.R`: produce tablas, figuras y el resumen serializado del analisis.
- `02_export_observable_json.R`: escribe en `outputs/observable/` un JSON por grafico para la version interactiva del articulo en elquantificador.org.

## Naming Convention
Los nombres empiezan con un prefijo numerico y luego resumen el tema del output.

## Dependencies
Lee datasets analiticos desde `data/final/` y escribe a `outputs/`.
