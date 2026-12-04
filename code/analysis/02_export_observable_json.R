# ============================================================
# Exportar los datos de los gráficos interactivos
# Author: Daniel Sánchez Pazmiño
# Purpose: Escribir un JSON por gráfico del artículo para la versión
#   interactiva (Observable Plot) en elquantificador.org. Los valores
#   salen de las mismas tablas que dibuja
#   code/analysis/01_describe_market_tools.R, con sus colores y su orden.
# Inputs:  outputs/tables/familias_ocupacionales.csv,
#   outputs/tables/herramientas_demandadas.csv,
#   outputs/tables/competencias_tecnicas.csv,
#   outputs/tables/habilidades_suaves.csv
# Outputs: outputs/observable/grafico1.json ... grafico4.json
# ============================================================

# 0. Setup ----

library(dplyr)
library(jsonlite)
library(purrr)
library(readr)

tables_dir <- "outputs/tables"
output_dir <- "outputs/observable"
script_path <- "code/analysis/02_export_observable_json.R"
chart_prefix <- "empleadores-2026"

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Los mismos colores de los gráficos de R: azul para todas las barras y
# vino para la categoría que el texto destaca.

quanti_blue <- "#6FA8DC"
quanti_burgundy <- "#A94442"

# Las etiquetas redondean el porcentaje a enteros, como en los PNG.

pct_label <- function(x) paste0(round(100 * x), "%")

# 1. Read inputs ----

familias <- read_csv(
  file.path(tables_dir, "familias_ocupacionales.csv"),
  show_col_types = FALSE
)

herramientas <- read_csv(
  file.path(tables_dir, "herramientas_demandadas.csv"),
  show_col_types = FALSE
)

competencias <- read_csv(
  file.path(tables_dir, "competencias_tecnicas.csv"),
  show_col_types = FALSE
)

habilidades_suaves <- read_csv(
  file.path(tables_dir, "habilidades_suaves.csv"),
  show_col_types = FALSE
)

# 2. Gráfico 1: familias ocupacionales ----

# Barras horizontales de mayor a menor, con el conteo de ofertas al final.

familias_data <- familias |>
  arrange(desc(n_ofertas)) |>
  transmute(
    familia,
    n_ofertas,
    porcentaje = round(100 * porcentaje, 1),
    etiqueta = as.character(n_ofertas)
  )

grafico1_json <- list(
  id = paste0(chart_prefix, "-grafico1"),
  kind = "horizontal-bar",
  config = list(
    category = "familia",
    series = "familia",
    category_order = familias_data$familia,
    value = "n_ofertas",
    label = "etiqueta",
    label_offset = 6,
    x_domain = c(0, 520),
    margin_left = 140,
    x_ticks_compact = 3,
    hide_legend = TRUE,
    palette = set_names(
      if_else(
        familias_data$familia == "Adyacente a datos",
        quanti_burgundy,
        quanti_blue
      ),
      familias_data$familia
    ) |>
      as.list(),
    tip_fields = list(
      list(field = "familia", label = "Familia"),
      list(field = "n_ofertas", label = "Ofertas"),
      list(
        field = "porcentaje",
        label = "Parte del universo analítico",
        format = "percent_points"
      )
    )
  ),
  source_script = script_path,
  data = familias_data
)

# 3. Gráficos 2 y 3: herramientas y competencias técnicas ----

# Columnas verticales en el orden fijo del script de R, con el porcentaje
# de ofertas con habilidades declaradas encima de cada barra.

herramientas_data <- herramientas |>
  transmute(
    habilidad = skill,
    n_ofertas,
    etiqueta = pct_label(porcentaje),
    porcentaje = round(100 * porcentaje, 1)
  )

competencias_data <- competencias |>
  transmute(
    habilidad = skill,
    n_ofertas,
    etiqueta = pct_label(porcentaje),
    porcentaje = round(100 * porcentaje, 1)
  )

bar_tip_fields <- list(
  list(field = "habilidad", label = "Habilidad"),
  list(field = "porcentaje", label = "Ofertas", format = "percent_points"),
  list(field = "n_ofertas", label = "Número de ofertas")
)

grafico2_json <- list(
  id = paste0(chart_prefix, "-grafico2"),
  kind = "bar",
  config = list(
    x = "habilidad",
    y = "porcentaje",
    label = "etiqueta",
    y_format = "percent_points",
    palette = set_names(
      if_else(
        herramientas_data$habilidad == "Excel",
        quanti_burgundy,
        quanti_blue
      ),
      herramientas_data$habilidad
    ) |>
      as.list(),
    tip_fields = bar_tip_fields
  ),
  source_script = script_path,
  data = herramientas_data
)

grafico3_json <- list(
  id = paste0(chart_prefix, "-grafico3"),
  kind = "bar",
  config = list(
    x = "habilidad",
    y = "porcentaje",
    label = "etiqueta",
    y_format = "percent_points",
    palette = set_names(
      if_else(
        competencias_data$habilidad == "KPIs",
        quanti_burgundy,
        quanti_blue
      ),
      competencias_data$habilidad
    ) |>
      as.list(),
    tip_fields = bar_tip_fields
  ),
  source_script = script_path,
  data = competencias_data
)

# 4. Gráfico 4: habilidades blandas ----

# Porcentaje sobre todo el universo analítico, de mayor a menor.

suaves_data <- habilidades_suaves |>
  arrange(desc(porcentaje)) |>
  transmute(
    habilidad = skill,
    n_ofertas,
    etiqueta = pct_label(porcentaje),
    porcentaje = round(100 * porcentaje, 1)
  )

grafico4_json <- list(
  id = paste0(chart_prefix, "-grafico4"),
  kind = "horizontal-bar",
  config = list(
    category = "habilidad",
    series = "habilidad",
    category_order = suaves_data$habilidad,
    value = "porcentaje",
    value_format = "percent_points",
    label = "etiqueta",
    label_offset = 0.8,
    x_domain = c(0, 55),
    margin_left = 140,
    x_ticks_compact = 3,
    hide_legend = TRUE,
    palette = set_names(
      if_else(
        suaves_data$habilidad == "Organización",
        quanti_burgundy,
        quanti_blue
      ),
      suaves_data$habilidad
    ) |>
      as.list(),
    tip_fields = list(
      list(field = "habilidad", label = "Habilidad"),
      list(field = "porcentaje", label = "Ofertas", format = "percent_points"),
      list(field = "n_ofertas", label = "Número de ofertas")
    )
  ),
  source_script = script_path,
  data = suaves_data
)

# 5. Write outputs ----

charts <- list(
  grafico1 = grafico1_json,
  grafico2 = grafico2_json,
  grafico3 = grafico3_json,
  grafico4 = grafico4_json
)

iwalk(
  charts,
  \(chart, name) write_json(
    chart,
    file.path(output_dir, paste0(name, ".json")),
    auto_unbox = TRUE,
    digits = NA,
    pretty = TRUE,
    dataframe = "rows"
  )
)

message("JSON de los gráficos interactivos escritos en ", output_dir)
