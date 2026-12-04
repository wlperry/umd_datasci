# ==========================================================
# Activity 11 - HOMEWORK: sugar maple
# Name:
# Date:
#
# Save as scripts/11_regression_homework.R
#
# *** THIS IS THE FILE YOU TURN IN. ***
#
# Now do the same thing on your own, with leaves I collected
# from sugar maple trees:
#
#   data/2026_09_02_sugar_maple_leaf_area.xlsx
#
# ONE difference: these leaves were measured on a scanner,
# so the area is already in the file as total_area_cm2.
# There is no tracing paper to convert. Your regression is
# therefore leaf MASS against leaf AREA, which gives you the
# mass of one square centimetre of LEAF.
#
# The columns you need: tree, side, total_area_cm2, mass_g
#
# HOW THIS FILE WORKS
# 1. The code runs top to bottom in numbered sections. The
#    numbers match your in-class script scripts/11_regression.R
#    (section 3 here matches section 3 there, and so on).
#    Section 5 is skipped - there is nothing to convert.
# 2. The libraries and the data are loaded for you at the
#    top. Where it says YOUR CODE, copy the same-numbered
#    section from your in-class script; most lines change
#    only by a name.
# 3. Answer every QB box. Type after "ANSWER:" and start
#    every line with #
#
# It must run top to bottom (Ctrl/Cmd + Shift + Enter) with
# no errors before you hand it in.
# ==========================================================

# Load libraries -------------------------------------------
library(readxl)    # read Excel files
library(tidyverse) # dplyr + ggplot2
library(janitor)   # clean_names()


# ---- 1-2: The study, and read the data -------------------
# Read the sugar maple data
maple_df <-
  read_excel("data/2026_09_02_sugar_maple_leaf_area.xlsx") %>%
  clean_names()

maple_df

# Look at it. How many trees? How many leaves per tree per
# side?

# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. What is the QUESTION of this study?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. What are the HYPOTHESES, for area and for mass?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- 3: The regression ------------------------------------
# YOUR CODE: plot mass_g against total_area_cm2 - area on x,
#            mass on y, for the same reason as in class.
# YOUR CODE: fit it with lm() -> maple_model, then summary().
#
# NOTE: the maple areas were scanned, so you do NOT need to
#       convert anything. You already have the area.


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. Write down the intercept and the slope, out of
#      scientific notation. What is the mass of 1 cm2 of
#      leaf? And of 1 m2?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- 4: Check the assumptions -----------------------------
# YOUR CODE: par(mfrow = c(2, 2)), plot() the model, then
#            set par(mfrow = c(1, 1)) again.


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. Are the assumptions of the regression met? Say
#      what you see in each of the four plots. Is it
#      better or worse behaved than the paper?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- 5: SKIPPED - the area is already in the file --------

# ---- 6: One value per tree per side -----------------------
# Two leaves from the same side of the same tree are not
# independent - same pseudoreplication problem as in class.
#
# YOUR CODE: group_by() the tree and the side, then
#            summarize() the mean area and the mean mass
#            -> tree_df


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. How many rows did you end up with, and why that
#      number?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- 7: Paired t-tests ------------------------------------
# Each tree has a sunny side AND a shady side, so the tree
# is the pair.
#
# YOUR CODE: pivot_wider() to one row per tree -> wide_df
# YOUR CODE: paired t-test on area, and on mass.


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. What do you CONCLUDE from the two paired t-tests?
#      Mean difference, t, df and p for each, then what it
#      means in plain words. Which side has the bigger
#      leaves, and is the result clearer or murkier than
#      the class data? Why might that be?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- Before you hand in -----------------------------------
# Session > Restart R, then run the whole script top to
# bottom (Ctrl/Cmd + Shift + Enter) and make sure there are
# no errors.
