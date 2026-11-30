# ==========================================================
# Activity 30 - PCA III: two possums, and PERMANOVA
# Name:
# Date:
#
# Save as scripts/30_pca_possum.R
#
# HOW THIS FILE WORKS
# - Each section matches a Part on the activity page.
# - The code is on the activity page, ABOVE each section's
#   explanation. Type it into the blank space, then run it.
# - Sections marked [ALREADY WRITTEN] are done for you.
#
# Install once, before class: install.packages("vegan")
# ==========================================================


# ---- 1 Libraries and data [ALREADY WRITTEN] --------------
library(tidyverse)
library(plotly)
library(ggrepel)
library(leaflet)
library(vegan)

sites <- read_csv("data/possum_sites.csv")

possum_df <- read_csv("data/possum.csv") %>%
  left_join(sites, by = "site") %>%
  drop_na(foot_l)

invisible(NULL)


# ---- 2 Map the seven sites -------------------------------
# leaflet() of the sites table, coloured by species



invisible(NULL)


# ---- 3 Nine measurements and their correlations ----------
# select() the nine into possum_meas, then cor()



invisible(NULL)


# ---- 4 Run the PCA ---------------------------------------
# prcomp() with scale. = TRUE, then summary()



invisible(NULL)


# ---- 5 The loadings --------------------------------------
# Loadings for PC1 and PC2, rounded



invisible(NULL)


# ---- 6 The big reveal ------------------------------------
# Glue the scores on, then plot PC1 vs PC2 coloured by species



invisible(NULL)


# ---- 7 Prove the gap, then check the raw data ------------
# PC2 range by species, then mean ears / feet / tail by species



invisible(NULL)


# ---- 8 Hover to find the sites ---------------------------
# ggplot() saved as hover_plot, then ggplotly()



invisible(NULL)


# ---- 9 The biplot ----------------------------------------
# [ALREADY WRITTEN] loadings turned into arrows
arrows_df <- as_tibble(possum_pca$rotation[, 1:2], rownames = "measure") %>%
  mutate(PC1 = PC1 * 4,
         PC2 = PC2 * 4)

# Type the biplot ggplot() here:



invisible(NULL)


# ---- 10 PERMANOVA ----------------------------------------
# dist(scale()), set.seed(42), then adonis2()



invisible(NULL)


# ---- 11 Check the spread ---------------------------------
# betadisper(), set.seed(42), then permutest()



invisible(NULL)
