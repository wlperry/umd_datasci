# ==========================================================
# INSTRUCTOR ONLY - where the Module 30 possum files came from
#
# You do not need to run this. Every file it makes is
# already in content/pca_possum/data/. It is here so the
# provenance is on the record.
#
# Run from the module folder:
#   Rscript --vanilla scripts/00_build_module_data.R
# ==========================================================

# ---- 1 possum.csv ----------------------------------------
# A straight copy of content/anova_one_factor/data/possum.csv
# (the 14-column DAAG::possum, snake_case names), so Module 24
# and Module 30 use the same 104 animals.
#
# Lindenmayer DB, Viggers KL, Cunningham RB, Donnelly CF (1995)
# Morphological variation among populations of the mountain
# brushtail possum, Trichosurus caninus Ogilby. Australian
# Journal of Zoology 43: 449-458. doi:10.1071/ZO9950449
#
# The 2002 follow-up split the animals into two species:
# Lindenmayer DB, Dubach J, Viggers KL (2002) Geographic
# dimorphism in the mountain brushtail possum (Trichosurus
# caninus): the case for a new species. Australian Journal of
# Zoology 50: 369-393. doi:10.1071/ZO01047
#   Victoria (sites 1-2)  -> T. cunninghami (mountain brushtail)
#   NSW + Qld (sites 3-7) -> T. caninus     (short-eared possum)

library(tidyverse)

# ---- 2 possum_sites.csv ----------------------------------
# One row per trapping site. Coordinates and altitude from
# DAAG::possumsites; site numbers and names match Module 24's
# case_when().
sites <- tribble(
  ~site, ~site_name,     ~state, ~longitude, ~latitude, ~altitude_m,
  1,     "Cambarville",  "Vic",  145.8833,   -37.55000, 800,
  2,     "Bellbird",     "Vic",  148.8000,   -37.61667, 300,
  3,     "Whian Whian",  "NSW",  153.3333,   -28.61667, 400,
  4,     "Byrangery",    "NSW",  153.4167,   -28.61667, 200,
  5,     "Conondale",    "Qld",  152.5833,   -26.43333, 400,
  6,     "Allyn River",  "NSW",  151.4667,   -32.11667, 300,
  7,     "Bulburin",     "Qld",  151.4667,   -24.55000, 600) %>%
  mutate(species = if_else(state == "Vic", "cunninghami", "caninus"))

# check against DAAG if it is installed
if (requireNamespace("DAAG", quietly = TRUE)) {
  ps <- DAAG::possumsites
  stopifnot(all.equal(ps[sites$site_name, "Latitude"], sites$latitude, tolerance = 1e-4))
}

write_csv(sites, "data/possum_sites.csv")

# ---- 3 possum_gbif.csv -----------------------------------
# GBIF occurrence records for both species - the background
# range on the lecture map. Students never download this.
# Cite: GBIF.org, occurrence search, downloaded 2026-11-30.
library(rgbif)

get_species <- function(sci_name, label) {
  occ_data(scientificName = sci_name, country = "AU",
           hasCoordinate = TRUE, hasGeospatialIssue = FALSE,
           limit = 3000)$data %>%
    select(any_of(c("decimalLongitude", "decimalLatitude", "year",
                    "basisOfRecord"))) %>%
    rename(longitude = decimalLongitude, latitude = decimalLatitude) %>%
    mutate(species = label)
}

gbif <- bind_rows(
  get_species("Trichosurus caninus",     "caninus"),
  get_species("Trichosurus cunninghami", "cunninghami")) %>%
  # east-coast mainland only; drops a few mis-georeferenced points
  filter(longitude > 140, latitude < -15, latitude > -39.5) %>%
  # Before 2002 both animals were one species, and ~290 GBIF
  # "cunninghami" records sit up on the Qld/NSW border, inside
  # caninus country - old one-name records re-labelled. Keep
  # each species on its own side of the split (Allyn River,
  # 32.1 S, is caninus in the 2002 paper).
  filter((species == "cunninghami" & latitude < -32.5) |
         (species == "caninus"     & latitude > -35)) %>%
  mutate(longitude = round(longitude, 3), latitude = round(latitude, 3)) %>%
  distinct(species, longitude, latitude, .keep_all = TRUE)

count(gbif, species)
write_csv(gbif, "data/possum_gbif.csv")
