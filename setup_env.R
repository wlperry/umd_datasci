# ==========================================================
# UMD Data Science: install every R package the course uses.
#
# Run this ONCE, before the first class:
#   source("setup_env.R")
# It only installs what you are missing, so it is safe to run again.
# ==========================================================

cran_packages <- c(
  # data, plots, project
  "tidyverse", "janitor", "readxl", "writexl", "skimr", "patchwork",
  "ggrepel", "palmerpenguins", "plotly", "jsonlite",
  # tests and models
  "broom", "car", "effectsize", "emmeans", "multcomp", "multcompView",
  "performance", "see", "FSA",
  # multivariate (PCA, PERMANOVA)
  "vegan",
  # maps and online data
  "sf", "maps", "leaflet", "rgbif", "GSODR", "nasapower",
  # reports (Quarto)
  "rmarkdown", "knitr", "quarto"
)

missing <- setdiff(cran_packages, rownames(installed.packages()))
if (length(missing) > 0) install.packages(missing)

# Report anything that is still missing.
still_missing <- setdiff(cran_packages, rownames(installed.packages()))
if (length(still_missing) == 0) {
  message("All packages installed. You are ready for class.")
} else {
  message("Still missing: ", paste(still_missing, collapse = ", "))
}
