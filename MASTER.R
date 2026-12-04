# ============================================================
# Reproducir el artículo
# Author: Daniel Sánchez Pazmiño
# Purpose: Ejecutar en orden los scripts de limpieza y análisis del
#   mercado laboral de datos en Ecuador desde la raíz del repositorio.
#   Ver el artículo es un paso aparte, documentado en README.md.
# Inputs:  data/raw/ofertas_2026-06-17.csv, data/raw/ofertas_2026-07-16.csv,
#   data/raw/ofertas_2026-07-26.csv y los scripts de code/
# Outputs: data/intermediate, data/final, outputs/graphs y outputs/tables
# ============================================================

# 0. Setup ----

library(purrr)

pipeline_scripts <- c(
  "code/cleaning/01_build_analysis_sample.R",
  "code/analysis/01_describe_market_tools.R",
  "code/analysis/02_export_observable_json.R"
)

# 1. Run the pipeline ----

# Cada script corre en su propio entorno para que los objetos no pasen de
# un paso a otro; un stop() en cualquier script detiene la corrida.

walk(
  pipeline_scripts,
  \(pipeline_script) {
    source(pipeline_script, local = new.env(), encoding = "UTF-8")
  }
)

# 2. Write run record ----

dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

writeLines(
  capture.output(sessionInfo()),
  "outputs/tables/session_info.txt"
)

message("Pipeline completo. Revisa outputs/.")
