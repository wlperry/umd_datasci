# ==========================================================
# Activity 10 - HOMEWORK: sugar maple leaf MASS
# Name:
# Date:
#
# Save as scripts/10_t_tests_2_homework.R
#
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you ran the whole maple workflow on leaf AREA
# (sections A7-A12 of scripts/10_t_tests_2.R). Here you run
# the same workflow on leaf MASS (mass_g). Leaf mass tells a
# DIFFERENT story from leaf area - watch the assumption
# checks and what each test says.
#
# HOW THIS FILE WORKS
# 1. The code runs top to bottom in numbered sections. The
#    numbers match your in-class script (B7 matches A7, and
#    so on up to B12).
# 2. Where it says YOUR CODE, copy the matching in-class
#    chunk and change what needs changing:
#      - the variable is mass_g, not total_area_cm2
#      - call the averaged column `mass` (not `area`) - then
#        every later `area` becomes `mass`
#      - use new names: mass_tree_df, mass_wide_df,
#        mass_2s_model, mass_paired_model, mass_results_plot
#      - fix the plot's y-axis label and the ggsave() file
#        name
# 3. Every chunk needs a # comment saying what it does.
# 4. Answer every QB box. Type after "ANSWER:" and start
#    every line with #
#
# It must run top to bottom (Ctrl/Cmd + Shift + Enter) with
# no errors before you hand it in. You need a figures/
# folder in your project for B11.
# ==========================================================

# Load libraries -------------------------------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2 + pivot_wider()
library(janitor)     # clean_names()
library(car)         # leveneTest()

# Load the sugar maple data --------------------------------
maple_df <-
  read_excel("data/2026_09_02_sugar_maple_leaf_area.xlsx") %>%
  clean_names()

glimpse(maple_df)


# ---- B7: Average per tree and side  (copy A7) ------------
# YOUR CODE: mass_tree_df — mean mass_g per tree and side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. How many rows does mass_tree_df have? What is one
#      row now - a leaf, a side of a tree, or a tree?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B8: Two-sample — check, then test  (copy A8) --------
# YOUR CODE: Shapiro-Wilk p for each side (tree means)


# YOUR CODE: Levene's test


# YOUR CODE: Welch's two-sample t-test -> mass_2s_model


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. Assumptions OK? t, df, p? Reject or fail to reject?
#      Is this the same answer you got for leaf area?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B9: The slope plot  (copy A9) ------------------------
# YOUR CODE: one line per tree, sunny -> shady


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. How many lines go up? What does that suggest,
#      whatever the two-sample test said?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B10: Paired — check, then test  (copy A10) ----------
# YOUR CODE: mass_wide_df — pivot_wider + diff column


# YOUR CODE: QQ plot of the differences


# YOUR CODE: Shapiro-Wilk on the differences


# YOUR CODE: paired t-test -> mass_paired_model


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. Differences normal enough? Paired t, df, p, and
#      mean difference? The two-sample and paired tests
#      disagree for mass — which one do you trust, and
#      WHY? (Think about the design.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B11: Plot and report the paired result  (copy A11) --
# YOUR CODE: label from mass_paired_model


# YOUR CODE: mass_results_plot — grey tree lines + mean ± SE
#            (fix the y-axis label: this is mass in g!)


# YOUR CODE: save it as figures/maple_mass_paired_plot.png


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. Results sentence for the paired test on mass:
#      [Finding] (paired t-test: t(df) = X.XX, p = X.XXX;
#      mean difference = X.XX g).
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B12: Rank-based backups  (copy A12) ------------------
# YOUR CODE: Mann-Whitney U on the tree means


# YOUR CODE: Wilcoxon signed-rank (paired)


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. Do the rank-based tests tell the same story as the
#      t-tests? Based on your assumption checks, which
#      test should go in a report — and why?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- Before you hand in -----------------------------------
# Session > Restart R, then run the whole script top to
# bottom (Ctrl/Cmd + Shift + Enter) and make sure there are
# no errors.
