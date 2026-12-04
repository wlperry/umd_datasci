# ==========================================================
# Activity 19 - HOMEWORK: summarize it, then join your own
#                         table
# Name:
# Date:
#
# Save as scripts/19_joins_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you joined the capture events onto the released
# fishers and built one analysis-ready table,
# fisher_analysis. Here you summarize that table, count
# recaptures with a filtering join, and join on a small
# table of your own.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    Sections 1, 3 and 11 match your in-class script.
#    Sections H1 to H3 are new.
# 3. HELPER CODE is written where something is new.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/19_joins.R, or write the new
#    code the section asks for.
#
# You need data/fisher_captures.csv and
# data/fisher_individuals.csv, same as class.
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section H1) Mean mass of females and of males, with
#      both sample sizes. Fishers are strongly sexually
#      dimorphic - does your answer match that?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section H1) Which release-site-and-sex combination
#      has the most capture events? Does that tell you about
#      the ANIMALS, or about where the CREWS spent their
#      time? Say which, and how you would tell the two apart.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section H2) The most-recaptured fisher and its
#      count, and how many fishers were caught exactly once.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section H3) Paste your tibble() and say which join
#      you chose and why.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section H3) Your table covers only some of the
#      fishers. How many rows came back with NA in your new
#      column, and is that a problem or exactly what you
#      asked for?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. Across everything in this activity, what surprised
#      you MOST about joining these two tables? Be specific -
#      name the numbers or rows that surprised you and say
#      what you expected instead. "Nothing surprised me" is
#      not an answer. If the joins went smoothly, the
#      surprise might be how many capture events could not
#      be tied to a known animal, or how many released
#      fishers were never seen again.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- Libraries [HELPER CODE] -----------------------------
library(tidyverse)

invisible(NULL)


# ---- 1 Load both tables ----------------------------------
# YOUR CODE (copy section 1 from class): read both files
# into captures_df and individuals_df.



invisible(NULL)


# ---- 3 Clean the key -------------------------------------
# YOUR CODE (copy the str_to_upper() step from section 3).
# Skip it and every join below quietly returns NAs.



invisible(NULL)


# ---- 11 Build one analysis-ready table -------------------
# YOUR CODE (copy section 11 from class): the inner_join,
# the days_since_release mutate, and the select() that
# renames site.y to release_site and site.x to
# capture_site. Call it fisher_analysis.
# (You do not need the write_csv() line here.)



invisible(NULL)


# ---- H1 Summarize the joined table -----------------------
# Using fisher_analysis, write TWO summaries:  -> QB1, QB2
#   1. mean mass_kg by sex, with the sample size for each
#      (group_by() + summarize() with n() and mean())
#   2. capture-event count by release_site and sex
#      (count() takes more than one column)

# YOUR CODE:



invisible(NULL)


# ---- H2 Recaptures per fisher ----------------------------
# Count how many times each IDENTIFIED fisher was caught.
# Use a filtering join, not a mutating one - you need no
# new columns.                                     -> QB3
#
# [HELPER CODE] the shape of it. semi_join() keeps only the
# capture events whose animal_id IS in individuals_df -
# which drops "UNK". Then count() each animal. Uncomment
# and finish it (fill in the ___):
#
# recaptures_df <- captures_df %>%
#   semi_join(individuals_df, by = c("animal_id" = "fisher_id")) %>%
#   count(___, sort = TRUE)
#
# Then: how many fishers have n == 1?

# YOUR CODE:



invisible(NULL)


# ---- H3 Join in a table of your own ----------------------
# Build a small tibble() - four or five rows - keyed by
# fisher_id, holding something you invent (home-range size
# in km^2, collar battery status, field crew name). Use
# real fisher_id values from individuals_df. Then join it
# onto the fisher data on the key.           -> QB4, QB5
#
# [HELPER CODE] how tibble() builds a table - one line per
# COLUMN, every column the same length:
#
# my_df <- tibble(
#   fisher_id = c("F01", "F02", "F03"),
#   crew      = c("north", "north", "south")
# )
#
# fisher_analysis calls the key animal_id, so remember
# by = c("animal_id" = "fisher_id") if you join onto it.
# To count the NAs in your new column:
#   sum(is.na(your_joined_df$your_new_column))

# YOUR CODE:



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean.
# ==========================================================
