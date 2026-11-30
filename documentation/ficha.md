# Ficha del artículo

Es el único lugar con datos propios del artículo; el README sigue la
plantilla común de los repositorios de El Quantificador.

## Identificación

- **Título:** ¿Qué quieren los empleadores ecuatorianos cuando buscan perfiles de datos?
- **Autoría:** Daniel Sánchez Pazmiño
- **Fecha de publicación:** 2026-08-06
- **Artículo publicado:** https://elquantificador.org/post/economia/2026-08-06-que-quieren-los-empleadores-ecuatorianos/
- **Categoría:** Economía
- **Edición:** Julio-Diciembre 2026
- **Identificador del PDF (`doc_id`):** QNT-2495-FB43-5FBD

## Estado

Publicado el 2026-08-06. El texto publicado está en `article/index.md` y su PDF
en `pdf/articulos/2026-08-06-empleadores.pdf`. En el sitio, el repositorio
enlazado es `dsanchezp18/quanti-jobs-scraping`; este es su repositorio en la
organización.

El repositorio se adaptó a la plantilla en noviembre de 2026: `MASTER.R`
corre de punta a punta y reproduce las tablas y las cuatro figuras del
artículo (ver Verificación).

## Pregunta y alcance

El artículo pregunta qué piden hoy los empleadores ecuatorianos cuando
contratan perfiles vinculados a datos, con foco en herramientas y competencias
técnicas. Usa ofertas laborales públicas de Multitrabajos, Computrabajo y
Mipleo, acumuladas en tres cortes entre el 17 de junio y el 26 de julio de
2026, con cobertura nacional. La unidad de análisis es la oferta única por
portal y anuncio: 1.536 registros brutos, 916 ofertas únicas, 523 en el
universo analítico y 457 con habilidades declaradas.

## Requisitos

- R 4.5.2 (la corrida de verificación; `outputs/tables/session_info.txt`
  guarda el registro completo).
- Paquetes de R: dplyr, forcats, ggplot2, purrr, readr, scales, stringr,
  svglite, tibble, tidyr. Para revisar el estilo: lintr y styler.
- Pasos manuales: colocar los tres cortes crudos en `data/raw/` (ver Fuentes
  de datos).

## Fuentes de datos

| Fuente | Institución | Periodo | Acceso | Script |
|---|---|---|---|---|
| Ofertas laborales públicas de Multitrabajos, Computrabajo y Mipleo (tres cortes acumulados) | Portales Multitrabajos, Computrabajo y Mipleo; recolección por un pipeline separado de LIDE, no publicado | 2026-06-17 a 2026-07-26 | Manual: los cortes crudos no se publican y se guardan en Google Drive | `code/cleaning/01_build_analysis_sample.R` |

Los cortes contienen texto de ofertas, nombres de empresas y enlaces de
portales de terceros, por lo que LIDE decidió no publicarlos (ver
`DATA-NOTICE.md`) y `.gitignore` excluye `data/raw/`. Se guardan en la unidad
compartida de LIDE, carpeta
`El Quantificador/Articulos/Artículos EQ Daniel Sánchez-Pazmiño/Habilidades en ofertas de datos Ecuador 2026/Datos (ofertas crudas, uso interno)`
(id de la carpeta del proyecto `1Z_-KHkDkI-1l5l89uROfBb5n_A8HZqAz`). Para
obtenerlos, escribe a elquantificador@laboratoriolide.org.

En Drive, los dos primeros cortes conservan el nombre que les dio el pipeline
de recolección. Cópialos a `data/raw/` con el nombre que espera el script:

| Archivo en Drive | Nombre en `data/raw/` | Registros |
|---|---|---|
| `jobs_20260617_043911.csv` | `ofertas_2026-06-17.csv` | 268 |
| `jobs_20260716_013707.csv` | `ofertas_2026-07-16.csv` | 631 |
| `ofertas_2026-07-26.csv` | `ofertas_2026-07-26.csv` | 637 |

El código de scraping no forma parte de este repositorio. Ni el repositorio ni
el artículo citan una dirección oficial de cada portal.

## Salidas

- `outputs/tables/embudo_muestra.csv` y `cortes_acumulados.csv`: conteos del
  filtrado y de los cortes.
- `outputs/tables/herramientas_demandadas.csv`, `competencias_tecnicas.csv`,
  `habilidades_suaves.csv` y `combinaciones_herramientas.csv`: menciones en
  ofertas con habilidades.
- `outputs/tables/familias_ocupacionales.csv`,
  `skills_familias_principales.csv`, `fuentes_ofertas.csv`,
  `ciudades_ofertas.csv` y `modalidad_ofertas.csv`: composición del universo
  por familia, portal, ciudad y modalidad.
- `outputs/tables/mercado_datos_resumen.rds`: resumen serializado de las
  tablas.
- `outputs/tables/session_info.txt`: registro de la corrida.
- `outputs/graphs/familias_ocupacionales`, `herramientas_demandadas`,
  `competencias_tecnicas` y `habilidades_suaves`, en `.png` y `.svg`.
- `outputs/graphs/grafico1` a `grafico4` (`.png` y `.svg`): copias numeradas
  según el orden del texto (1 familias, 2 herramientas, 3 competencias,
  4 habilidades suaves). Antes se copiaban a `final_version/images/`; el
  pipeline ya no escribe en `article/`, así que una figura corregida se copia a
  `article/images/` a mano.
- `data/intermediate/ofertas_unicas.rds`,
  `data/final/ofertas_universo_analitico.csv` y
  `data/final/ofertas_con_habilidades.csv`: se generan al correr el flujo y no
  se versionan.

## Verificación

Corrida del 2026-11-29 con los cortes de Drive: el embudo da 1.536, 916, 523 y
457 ofertas, como en el artículo. Las tablas de `outputs/tables/` no cambian
respecto de las versionadas, y `outputs/graphs/grafico1.svg` a
`grafico4.svg` son idénticos byte a byte a `article/images/grafico1.svg` a
`grafico4.svg`.

## Material archivado

- `documentation/archive/final_version/`: borrador del artículo en formato del
  sitio (`index.Rmd`, con un slug distinto del publicado) y sus imágenes.
- `documentation/archive/borrador_articulo_quantificador.md` y
  `borrador_articulo_quantificador_2026-07-27_user-edit.md`: borradores
  previos.

## Historial del repositorio

Antes de la plantilla, el análisis vivía en
`code/analysis/01_market_tools_outputs.R` (ahora
`01_describe_market_tools.R`) y las figuras en `outputs/figures/` (ahora
`outputs/graphs/`). El README anterior describía el mismo flujo: acumular los
cortes de junio y julio, eliminar duplicados por `source` y `job_id`
conservando la observación más reciente y con descripción más completa,
filtrar al universo analítico marcado por el pipeline, construir la submuestra
con habilidades y calcular herramientas, competencias, combinaciones y
composición ocupacional.
