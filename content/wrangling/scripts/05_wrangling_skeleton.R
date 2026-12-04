# ==========================================================
# Activity 05 - Wrangling data
# Name:
# Date:
#
# Save as scripts/05_wrangling.R
#
# HOW THIS FILE WORKS
# - Each section matches a Part on the activity page.
# - Type the code from the activity into the blank space
#   under each comment, then run it. Type it - don't paste.
# - Sections marked [ALREADY WRITTEN] are done for you -
#   just run them.
# - The explanations are on the activity page, not here.
# - The THINK lines are to talk about with your neighbour,
#   not to answer here.
#
# You do NOT turn this file in. The homework is
# 05_wrangling_homework.R
# ==========================================================


# ---- 1 Libraries and data [ALREADY WRITTEN] --------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr for wrangling + ggplot2
library(janitor)     # clean_names()

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

invisible(NULL)


# ---- 2 Inspect the data ----------------------------------

# glimpse() - one row per column, with type + first values


# how many sunny and how many shady leaves? table(leaf_df$shade)


# THINK: which columns came in as <chr> and which as <dbl>?
# Is the design balanced (same n on each side)?

invisible(NULL)


# ---- 3a filter() - keep the rows you want ----------------

# keep only sunny leaves


# keep only leaves heavier than 0.5 g


# shady AND heavier than 0.5 g (comma = AND)


# your turn: leaves with thickness_mm greater than 0.16


# THINK: how many leaves came back? Mostly sunny or shady?
# What happens if you type = instead of == ?

invisible(NULL)


# ---- 3b select() - keep the columns you want -------------

# keep only shade and mass_g


# drop paper_mass_g (minus sign = drop)


# shade plus every column that ends in "_mm"


# your turn: lean_df with only shade and thickness_mm,
# then glimpse(lean_df)


# THINK: how many columns does lean_df have?

invisible(NULL)


# ---- 3c mutate() - add new columns -----------------------

# grams to milligrams: mass_mg


# size_class: "large" if mass_g > 0.5, otherwise "small"


# your turn: petiole_cm = petiole_mm / 10


# THINK: did mutate() replace mass_g or add a column next to
# it? What is the longest petiole, in cm?

invisible(NULL)


# ---- 3d arrange() - sort the rows ------------------------

# lightest leaves first


# heaviest leaves first - desc()


# by shade, then heaviest first within each shade


# your turn: sort by thickness_mm, thickest first


# THINK: is the thickest leaf sunny or shady?

invisible(NULL)


# ---- 3e The full pipeline --------------------------------

# leaf_clean_df: filter -> select -> mutate -> arrange,
# then head(leaf_clean_df)


# THINK: read the pipeline out loud, one %>% at a time.
# What does each step do?

invisible(NULL)


# ---- 4 Review and checkpoint -----------------------------
# No new code. Session > Restart R, then run this whole file
# top to bottom with Ctrl/Cmd + Shift + Enter. It must run
# clean before you start the homework.

invisible(NULL)


# ---- 5 Going further (optional) - mutate, then plot ------

# size_class, then a geom_bar() of shade, filled by
# size_class, with position = "dodge"


# your turn: change "dodge" to "fill" and run it again


# THINK: what does dodge show you, and what does fill show
# you?

invisible(NULL)


# ==========================================================
# Done. Now open 05_wrangling_homework.R - that is the file
# you turn in.
# ==========================================================
