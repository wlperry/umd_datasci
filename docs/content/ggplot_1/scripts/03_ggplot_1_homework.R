# ==========================================================
# Activity 03 - HOMEWORK: your own mean +/- SE combo plot
# Name:
# Date:
#
# Save as scripts/03_ggplot_1_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you used one trick at a time: colors, facets,
# stat_summary(). Now you combine them on PETIOLE LENGTH
# (petiole_mm) instead of leaf mass - with choices that are
# yours alone.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments (start every line with #).
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script, and
#    each section says which questions it unlocks.
# 3. HELPER CODE is written for you. Just run it.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/03_ggplot_1.R and change the
#    parts the hint tells you to. The class code is shown,
#    commented out, right above each blank.
#
# Data: data/2026_09_03_data_sci_leaf_area.xlsx
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# ---- E1 · Your own combo plot (4 pts) --------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 4) Which two R colour names did you pick for
#      sunny and shady? (Not goldenrod / forestgreen, and
#      not the same pair as your neighbour.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 4b) After you add facet_wrap(~ shade), what
#      happens to the x-axis in each panel?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- E2 · Predict, then check (3 pts) --------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (BEFORE section 4b - no peeking) Sketch in words
#      the faceted mean +/- SE plot: two panels, roughly
#      where each mean and its error bar sit, which colour
#      goes where.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 4b) Now that you have run it, 2-3
#      sentences: were you right about which side has more
#      spread? Did faceting by shade look as redundant as
#      you expected?
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- E3 · Explain it, using YOUR plot (3 pts) ------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. Do your sunny and shady error bars overlap? Which
#      side has the higher mean, and by roughly how much?
#      What does that informally suggest about whether the
#      sides differ in petiole_mm?
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. If you had written "Shady" instead of "shady" inside
#      scale_color_manual(values = c(...)), what would the
#      plot have shown, and why does R treat those as
#      different?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. In plain language: what does facet_wrap() do to your
#      DATA that scale_color_manual() does NOT - and why
#      does that difference matter?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries and data [HELPER CODE] ------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2
library(janitor)     # clean_names()

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

glimpse(leaf_df)

invisible(NULL)


# ---- 4a Mean +/- SE of petiole_mm, your colours -> QB1 ---
# The class version, for leaf MASS (do not uncomment it):
#
# leaf_mean_se_plot <- leaf_df %>%
#   ggplot(aes(x = shade, y = mass_g, color = shade)) +
#   geom_jitter(width = 0.15, alpha = 0.35, size = 2) +
#   stat_summary(fun = mean, geom = "point", size = 4) +
#   stat_summary(
#     fun.data = mean_se,
#     geom = "errorbar",
#     width = 0.15,
#     linewidth = 0.9
#   ) +
#   scale_color_manual(values = c("sunny" = "goldenrod",
#                                 "shady" = "forestgreen")) +
#   labs(
#     title = "Mean ± SE Leaf Mass by Shade",
#     x = "Shade", y = "Leaf Mass (g)"
#   ) +
#   theme_minimal() +
#   theme(legend.position = "none")
#
# YOUR CODE: copy it below, then change
#   - leaf_mean_se_plot  ->  petiole_se_plot
#   - y = mass_g         ->  y = petiole_mm
#   - the two colours    ->  your own two colours (QB1)
#   - the title and y label to say petiole length (mm)
# Then type petiole_se_plot on its own line to draw it.
# Tip: colors() in the Console lists every R colour name.



invisible(NULL)


# ---- 4b Add facet_wrap()  -> QB2, QB3, QB4 ---------------
# Answer QB3 FIRST, then run this.
# [HELPER CODE] add a facet layer on top of your plot from
# 4a, and store the result as a new plot
petiole_facet_plot <- petiole_se_plot +
  facet_wrap(~ shade)

petiole_facet_plot

invisible(NULL)


# ---- 4c The numbers behind the plot  -> QB5 --------------
# [HELPER CODE] mean and SE of petiole_mm for each side,
# so you can check what your eyes see on the plot
leaf_df %>%
  group_by(shade) %>%
  summarize(
    n            = n(),
    mean_petiole = mean(petiole_mm),
    se_petiole   = sd(petiole_mm) / sqrt(n())
  )

invisible(NULL)


# ---- 5 Save your plot ------------------------------------
# The class version (do not uncomment it):
#
# ggsave("figures/leaf_mass_mean_se.png",
#        plot   = leaf_mean_se_plot,
#        width  = 5,
#        height = 5,
#        units  = "in",
#        dpi    = 300)
#
# YOUR CODE: save petiole_facet_plot as
# "figures/03_petiole_mean_se.png" at dpi = 300



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, both plots must draw, and
# figures/03_petiole_mean_se.png must exist.
# ==========================================================
