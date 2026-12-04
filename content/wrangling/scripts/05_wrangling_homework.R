# ==========================================================
# Activity 05 - HOMEWORK: three sizes of leaf, your cutoffs
# Name:
# Date:
#
# Save as scripts/05_wrangling_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you split the leaves into TWO groups at a fixed
# mass (0.5 g) with if_else(). Here you build THREE groups -
# "small", "medium", "large" - with cutoffs YOU pick, then
# count, filter, sort, and plot them with the same verbs
# you used in class.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    Each section says which questions it unlocks.
# 3. HELPER CODE is written where something is new.
# 4. Where it says YOUR CODE, copy the matching section from
#    your in-class scripts/05_wrangling.R and change what the
#    comment tells you to change.
# 5. Start every chunk of code you write with a short #
#    comment that says what it does.
#
# Class numbers, for comparing: 53 leaves (25 sunny, 28
# shady). With the class cutoff of 0.5 g, 27 leaves were
# "large" and 26 were "small".
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 2) Give the minimum, median, and maximum of
#      mass_g. Then give the TWO cutoff masses you picked
#      (small/medium and medium/large) and say in one
#      sentence why you picked them.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (answer BEFORE you run section 4) Which size category
#      do you expect to hold the most leaves overall? Why?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (answer BEFORE you run section 4) Do you expect the
#      sunny or the shady leaves to lean toward "large"?
#      Give one reason.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 4) How many leaves land in each size
#      category on each side? (Six numbers: small, medium,
#      large for sunny, and the same for shady.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section 4) Were your predictions in QB2 and QB3
#      right? If not, what is your best guess for why the
#      data came out the way it did?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. (section 5) How many "large" leaves are there? What
#      is the mass of the heaviest one, and which side and
#      which team is it from?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. (section 6) In your position = "fill" bar chart,
#      which side has the bigger SHARE of large leaves? Does
#      that agree with your counts in QB4?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. In plain words, what did your cutoff choices do to
#      the data? Move your upper cutoff up by 0.1 g, rerun
#      sections 3 and 4, and use your actual numbers to say
#      what changed. (Then put your cutoff back.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB9. case_when() and filter() can both split data into
#      groups. In your own words, what is the difference in
#      what each one DOES to the data frame? (Hint: look at
#      the number of rows each one gives you back.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries and data [HELPER CODE] ------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr for wrangling + ggplot2
library(janitor)     # clean_names()

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

invisible(NULL)


# ---- 2 Look at mass_g before you pick cutoffs [HELPER] ---
# summary() gives the min, quartiles, median, mean, and max
# of one column.  -> QB1
summary(leaf_df$mass_g)

# Pick two cutoffs that sit INSIDE the data - not 0 and not
# bigger than the max. The 1st and 3rd quartiles are one
# reasonable choice; round numbers like 0.4 and 0.6 are
# another. Your choice - just say why in QB1.

invisible(NULL)


# ---- 3 Three size categories with case_when() ------------
# [HELPER CODE] In class you used if_else() for TWO groups.
# case_when() does the same job, but takes as many groups
# as you like. Here is the class version, rewritten:
leaf_df %>%
  mutate(size_class = case_when(
    mass_g > 0.5 ~ "large",
    TRUE         ~ "small"
  )) %>%
  select(shade, mass_g, size_class) %>%
  head()

# How case_when() reads each line:  test ~ "label"
# It checks the lines from top to bottom and uses the FIRST
# one that is TRUE. The last line, TRUE ~ ..., catches
# everything left over.
#
# YOUR CODE: make a new data frame, leaf_size_df, from
# leaf_df with a column called size_category that holds
# "small", "medium", or "large". Use YOUR two cutoffs.
# The shape (fill in the two numbers, then uncomment):
#
# leaf_size_df <- leaf_df %>%
#   mutate(size_category = case_when(
#     mass_g < ____ ~ "small",
#     mass_g < ____ ~ "medium",
#     TRUE          ~ "large"
#   ))

# Answer QB2 and QB3 NOW, before you run section 4.

invisible(NULL)


# ---- 4 Count the leaves in each category [HELPER CODE] ---
# count() is new: it counts the rows for every combination
# of the columns you give it.  -> QB4, QB5
leaf_size_df %>%
  count(size_category)

leaf_size_df %>%
  count(shade, size_category)

invisible(NULL)


# ---- 5 Just the large leaves, heaviest first -------------
# YOUR CODE (copy sections 3a and 3d from class): start
# from leaf_size_df, filter() to size_category == "large",
# then arrange() by mass_g, heaviest first.  -> QB6



invisible(NULL)


# ---- 6 Plot the three categories -------------------------
# YOUR CODE (copy section 5 from class): a geom_bar() with
# shade on the x-axis, filled by size_category, with
# position = "fill". Start from leaf_size_df - you do NOT
# need the mutate() line, the column is already there.
# Change the labs() to match.  -> QB7



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, and the plot must draw.
# ==========================================================
