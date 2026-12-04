# ==========================================================
# Activity 15 - HOMEWORK: a different Great Lake
# Name:
# Date:
#
# Save as scripts/15_ice_pivot_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you built the whole workflow on Lake Superior:
# read, pivot long, fix the dates, find each winter's peak
# ice, model the trend, and get every month's slope. Here
# you run it end to end on a DIFFERENT Great Lake and
# compare.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script.
# 3. HELPER CODE is written where something is new - here,
#    only the URL for your lake.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/15_ice_pivot.R. Same code -
#    for most sections nothing at all changes.
#
# Needs an internet connection - the data is read off the
# web, like in class.
#
# Class numbers, for comparing (Lake Superior):
#   54 winters. Peak ice slope -0.68 % per year,
#   p = 0.008, R-squared = 0.13
#   Month slopes (% per year): Feb -0.62, Mar -0.61,
#   Jan -0.38, Dec -0.18, Apr -0.16
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (sections 1 and 3) Which lake did you pick? Give its
#      rows x columns before the pivot (ice_raw) and after
#      it (ice_long).
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 9) How many winters are in your lake's
#      record? Give the lowest-peak and highest-peak
#      winters, with their peak ice cover.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section 9) Slope (% per year), p-value, and
#      R-squared for peak ice on year. Significant at
#      alpha = 0.05?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. Lake Superior's slope is about -0.7 % per year. Is
#      your lake losing maximum ice FASTER or SLOWER than
#      Superior, and by how much?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section 10) Which month is your lake losing ice
#      fastest in? Is it the same month as Superior?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. Using YOUR slope, say in plain language how fast
#      your lake is losing (or gaining) maximum ice cover,
#      and how much total change that adds up to across the
#      whole record.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. Your lake is shallower than Superior. Shallower
#      water holds less heat. Explain in your own words how
#      depth could make one lake's ice respond faster to the
#      same warming than another's - and say whether your
#      slope actually came out the way that reasoning
#      predicts.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- Libraries [HELPER CODE] -----------------------------
library(tidyverse)
library(lubridate)

invisible(NULL)


# ---- 1 Read the raw file for YOUR lake -------------------
# [HELPER CODE] Pick ONE lake and put its file name at the
# end of the URL. Michigan is filled in as an example.
#
#     mic.txt Michigan   hur.txt Huron
#     eri.txt Erie       ont.txt Ontario

url <- "https://www.glerl.noaa.gov/data/ice/glicd/daily/mic.txt"

# YOUR CODE (copy the read.table() step from section 1 in
# class - it already uses url). Call it ice_raw, then run
# dim(ice_raw).                                  -> QB1



invisible(NULL)


# ---- 3 Pivot wide to long --------------------------------
# YOUR CODE (copy section 3 from class). Call it ice_long,
# then run dim(ice_long).                        -> QB1



invisible(NULL)


# ---- 4 Fix winters that cross the new year ---------------
# YOUR CODE (copy section 4 from class). Call it ice_clean.
# The ymd() warning about Feb-29 is expected, as in class.



invisible(NULL)


# ---- 9 Peak ice per winter, and its trend ----------------
# YOUR CODE (copy section 9 from class):    -> QB2, QB3
#   - slice_max() one row per year
#   - arrange() it to find the lowest and highest peaks
#   - lm(ice_cover ~ year), summary(), and a plot with a
#     geom_smooth(method = "lm") line



invisible(NULL)


# ---- 6 Pivot back to a wide table ------------------------
# YOUR CODE (copy section 6 from class). Call it
# ice_pivot_table - section 10 needs it.



invisible(NULL)


# ---- 10 Flip the wide table back to long -----------------
# YOUR CODE (copy section 10 from class):          -> QB5
#   - monthly_long, filtered to Dec, Jan, Feb, Mar, Apr
#   - monthly_slopes, one slope per month
#   - the faceted plot



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, and both plots must draw.
# ==========================================================
