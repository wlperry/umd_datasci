# ==========================================================
# Activity 04 - GGplot II: New Data, Coordinates,
#               Distributions, and Themes
# Name:
# Date:
#
# Save as scripts/04_ggplot_2.R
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
# 04_ggplot_2_homework.R
# ==========================================================


# ---- 1 Libraries and a new dataset [ALREADY WRITTEN] -----
library(tidyverse)      # dplyr + ggplot2
library(palmerpenguins) # penguins data, Palmer Station LTER

penguins_df <- penguins %>%
  drop_na(species, bill_length_mm, bill_depth_mm,
          flipper_length_mm, body_mass_g)

glimpse(penguins_df)    # look at the data right after loading

invisible(NULL)


# ---- 2 The same two plot types, on new data --------------
# a) scatter: body_mass_g vs flipper_length_mm, by species
# b) boxplot + jitter of body_mass_g by species
# c) Your turn: the boxplot for bill_length_mm



# THINK: Three clouds, or one big overlapping cloud?
# THINK: Which species has the longest bills?

invisible(NULL)


# ---- 3 Zoom in safely with coord_cartesian() -------------
# a) boxplot zoomed with coord_cartesian(ylim = c(3000, 5000))
# b) Your turn: ylim = c(3500, 4500)
# c) the ylim() trap - run it once
# d) count the penguins inside vs outside the window



# THINK: Did the boxes change shape when you zoomed?
# THINK: How many penguins did ylim(3000, 5000) drop, and
#        which species lost the most?

invisible(NULL)


# ---- 4 Two views of one distribution ---------------------
# a) histogram of body_mass_g
# b) density of body_mass_g
# c) Your turn: both again for flipper_length_mm



# THINK: Does flipper length look more or less "bumpy"
#        (more than one hump) than body mass?

invisible(NULL)


# ---- 5 A reusable theme file -----------------------------
# a) source("themes/r_themes_for_3_sizes.R"), then
#    body_mass_plot with theme_regular()
# b) body_mass_plot_styled with your own fill colors and
#    a bigger, bold title
# c) Your turn: theme_small() instead of theme_regular()



# THINK: What changes besides the text size?

invisible(NULL)


# ---- 6 Combine panels with patchwork ---------------------
# a) library(patchwork), xy_plot, combined_plot
# b) ggsave() combined_plot to figures/
# c) Your turn: / instead of + to stack the panels



# THINK: Side by side or stacked - which reads better?

invisible(NULL)


# ---- 7 Review and checkpoint -----------------------------
# Run the whole file top to bottom: Ctrl/Cmd + Shift + Enter
# THINK: Did it run clean? If not, read the error out loud.

invisible(NULL)
