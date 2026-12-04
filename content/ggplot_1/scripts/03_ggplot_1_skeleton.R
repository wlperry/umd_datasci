# ==========================================================
# Activity 03 - GGplot I: Grouped Summaries and Facets
# Name:
# Date:
#
# Save as scripts/03_ggplot_1.R
#
# HOW THIS FILE WORKS
# - Each section matches a Part on the activity page.
# - Type the code from the activity into the blank space
#   under each section, then run it. Type it - don't paste.
# - Start every chunk you type with a short # comment.
# - Sections marked [ALREADY WRITTEN] are done for you -
#   just run them.
# - THINK lines are for talking over with your neighbour.
#   Nothing to write down; nothing graded.
# - The explanations are on the activity page, not here.
#
# You do NOT turn this file in. The homework is
# 03_ggplot_1_homework.R
# ==========================================================


# ---- 1 Libraries and data [ALREADY WRITTEN] --------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr for wrangling + ggplot2 for plots
library(janitor)     # clean_names() tidies messy column names

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

glimpse(leaf_df)     # always look at a data frame right
                     # after loading

invisible(NULL)


# ---- 2 Piping into ggplot, and choosing colors -----------
# a) leaf_df %>% ggplot(): boxplot + jitter of mass_g
# b) Your turn: the same plot for petiole_mm
# c) add scale_fill_manual() with goldenrod / forestgreen
# d) Your turn: orange / darkgreen, then misspell "Shady"



# THINK: How many colors do you list in scale_fill_manual()
#        for two groups?
# THINK: What happened when you misspelled "shady"?

invisible(NULL)


# ---- 3 Facets - facet_wrap() and facet_grid() ------------
# a) histogram of mass_g with facet_wrap(~shade)
# b) Your turn: the same for thickness_mm (new binwidth)
# c) facet_grid(shade ~ .)
# d) Your turn: facet_grid(. ~ shade)



# THINK: What changed - rows or columns?
# THINK: When would you pick facet_grid() over
#        facet_wrap()?

invisible(NULL)


# ---- 4 Mean +/- SE with stat_summary() -------------------
# a) jitter + stat_summary(fun = mean) as a black dot
# b) store the mean +/- SE plot as leaf_mean_se_plot
# c) Your turn: fun = median instead of fun = mean



# THINK: mean_se returns three numbers per group. Two are
#        the ends of the error bar. What is the third?
# THINK: Do the sunny and shady error bars overlap? What
#        might that suggest?

invisible(NULL)


# ---- 5 Save your plot ------------------------------------
# ggsave() leaf_mean_se_plot to figures/ at dpi = 300



invisible(NULL)


# ---- 6 Review and checkpoint -----------------------------
# Run the whole file top to bottom: Ctrl/Cmd + Shift + Enter
# THINK: Did it run clean? If not, read the error out loud.

invisible(NULL)
