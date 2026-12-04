# ==========================================================
# Activity 06 - HOMEWORK: how thick are the leaves?
# Name:
# Date:
#
# Save as scripts/06_summary_stats_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you described leaf MASS (mass_g) on the sunny and
# shady sides. Here you run the same recipe on leaf
# THICKNESS (thickness_mm). Same 53 leaves, same file, same
# code - a different column. Then you group by TEAM instead
# of by side, and find out something about how the data
# were collected.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script.
# 3. HELPER CODE is written where something is new.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/06_summary_stats.R and change
#    mass_g (or paper_mass_g) to thickness_mm.
# 5. Start every chunk of code you write with a short #
#    comment that says what it does.
#
# Class numbers, for comparing (mass_g, by side):
#   shady  n = 28, mean 0.523 g, sd 0.148, se 0.028
#   sunny  n = 25, mean 0.505 g, sd 0.210, se 0.042
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 2) How many leaves are MISSING a
#      thickness_mm value? Which team and side is that leaf
#      from? Look at its other columns too - does anything
#      else about that row look odd?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 3) Give n, mean, sd, and se of thickness_mm
#      for EACH side. Round to 3 decimal places.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section 3) There are 28 shady leaves in the data. Is
#      that the n you got for shady thickness? Explain why
#      or why not, and what would have gone wrong if you had
#      used n() or nrow() instead of sum(!is.na()).
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 4) Do the numbers from summary_stats() match
#      your by-hand numbers from section 3? Give the 95%
#      confidence interval (ci_lower to ci_upper) for each
#      side.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section 4, grouped by team) Which team has the
#      THINNEST mean leaf, and which has the THICKEST? About
#      how many times thicker is the thickest than the
#      thinnest?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. Every team picked leaves from the SAME kind of tree.
#      Is it likely the leaves really differ that much in
#      thickness from team to team? Give one other reason
#      the team means could be so different. What does that
#      mean for comparing sunny vs shady thickness?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. (section 7) Using across() with sd, which side is
#      more spread out for each of mass_g, petiole_mm, and
#      thickness_mm?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. (section 8) Which team has NO paper_mass_g values at
#      all? What does summary_stats() print for that team,
#      and why?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB9. Three or four sentences, like a results paragraph:
#      give the mean (+/- SE) thickness for each side with
#      its n, say which side is thicker, and add one caution
#      about these data from QB5-QB6. No p-values - we have
#      not tested anything yet.
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries, data, and helpers [HELPER CODE] --------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2
library(janitor)     # clean_names()
library(skimr)       # fast descriptive summaries

leaf_df <- read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

# same themes/ folder as class
source("themes/r_themes_for_3_sizes.R")
source("themes/summary_stats_function.R")

invisible(NULL)


# ---- 2 The NA problem: counting thickness ----------------
# YOUR CODE (copy section 2 from class): filter() the rows
# that are MISSING thickness_mm, then compare nrow(leaf_df)
# with sum(!is.na(leaf_df$thickness_mm)).  -> QB1



invisible(NULL)


# ---- 3 Do it by hand: summarize() ------------------------
# YOUR CODE (copy section 3 from class - the group_by(shade)
# version): mean, variance, sd, n = sum(!is.na()), and se
# of thickness_mm for each side.  -> QB2, QB3



invisible(NULL)


# ---- 4 Package it: summary_stats() -----------------------
# YOUR CODE (copy section 4 from class): group_by(shade),
# then summary_stats(thickness_mm).  -> QB4



# [HELPER CODE] The same function, grouped by TEAM instead
# of by side. Only the group_by() column changed.  -> QB5
leaf_df %>%
  group_by(teams) %>%
  summary_stats(thickness_mm)

invisible(NULL)


# ---- 6 Fast overview with skimr (optional) ---------------
# YOUR CODE (optional - copy section 6 from class): skim()
# grouped by teams instead of shade. A good way to check
# your answers to QB5 and QB8.



invisible(NULL)


# ---- 7 The fast way: across() ----------------------------
# YOUR CODE (copy section 7 from class, the sd version):
# sd of mass_g, petiole_mm, and thickness_mm, by shade.
# -> QB7



invisible(NULL)


# ---- 8 Missing values by team [HELPER CODE] --------------
# How many rows each team has, and how many of those have a
# paper_mass_g value.  -> QB8
leaf_df %>%
  group_by(teams) %>%
  summarize(
    n_rows  = n(),
    n_paper = sum(!is.na(paper_mass_g))
  )

# YOUR CODE: group_by(teams), then summary_stats(paper_mass_g)
# -> QB8 (a warning about NaNs here is expected - QB8 asks
# you why)



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean - no errors. (Warnings are OK.)
# ==========================================================
