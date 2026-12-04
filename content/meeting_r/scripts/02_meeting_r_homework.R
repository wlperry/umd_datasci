# ==========================================================
# Activity 02 - HOMEWORK: same leaves, a different measurement
# Name:
# Date:
#
# Save as scripts/02_meeting_r_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you plotted leaf MASS (mass_g) for sunny and
# shady leaves. Here you do the same steps for PETIOLE
# LENGTH (petiole_mm) - the little stalk that holds the
# leaf to the twig. Same 53 leaves, a different ruler.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments (start every line with #).
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script, and
#    each section says which questions it unlocks.
# 3. HELPER CODE is written for you where something is new.
#    Just run it.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/02_meeting_r.R and change
#    mass_g to petiole_mm.
#
# Data: data/2026_09_03_data_sci_leaf_area.xlsx
#       data/2026_09_03_data_sci_leaf_area.csv
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 3) What is the mean of the six petiole
#      lengths in petiole_six? What does class() say it is?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 3) What does class() say mixed_values is?
#      Why did R change the numbers? (Hint: Activity 02,
#      "Data types inside vectors".)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section 6) From glimpse(): how many rows and how
#      many columns does leaf_df have? Does leaf_csv_df
#      have the same number?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 6) What type does glimpse() give for
#      petiole_mm? Which column has the most NA (blank)
#      cells, and how many?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section 7) What is the mean petiole length of all
#      53 leaves? Round to one decimal place.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. (section 8) From your boxplot: which side has the
#      longer petioles in the middle of the box (the thick
#      line, the median) - sunny or shady?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. (section 8) Does any single leaf look unusual - far
#      above or below the others on its side? Which side,
#      and roughly what petiole length?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. In Activity 01 we guessed shady leaves might be
#      bigger. In two sentences: does petiole length agree
#      with that guess, and is one plot enough to be sure?
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 3 Vectors and data types  -> QB1, QB2 ---------------
# [HELPER CODE] petiole lengths (mm) of the first six
# sunny leaves in the class data
petiole_six <- c(79, 63, 68, 35, 34, 40)

# YOUR CODE: the mean() of petiole_six, then its class()
# Hint: in class you did mean(leaf_mass) and class(mass_g)



# [HELPER CODE] a vector that mixes numbers and text
mixed_values <- c(79, 63, "sixty-eight")
mixed_values
class(mixed_values)

invisible(NULL)


# ---- 4 Libraries -----------------------------------------
# YOUR CODE (copy section 4 from class - the three
# library() lines):



invisible(NULL)


# ---- 5 Load the leaf data --------------------------------
# YOUR CODE (copy section 5 from class): read the Excel
# file into leaf_df with read_excel() %>% clean_names()



# [HELPER CODE] the same data from the CSV file
leaf_csv_df <-
  read_csv("data/2026_09_03_data_sci_leaf_area.csv") %>%
  clean_names()

invisible(NULL)


# ---- 6 Take a first look  -> QB3, QB4 --------------------
# YOUR CODE: glimpse() leaf_df, then glimpse() leaf_csv_df



# [HELPER CODE] count the NA (blank) cells in each column
colSums(is.na(leaf_df))

invisible(NULL)


# ---- 7 The pipe, and one column with $  -> QB5 -----------
# YOUR CODE: leaf_df, THEN names()  (copy from class)



# [HELPER CODE] pull one column with $ and take its mean.
# na.rm = TRUE skips any blank cells.
mean(leaf_df$petiole_mm, na.rm = TRUE)

invisible(NULL)


# ---- 8 Plot petiole length by shade  -> QB6, QB7 ---------
# YOUR CODE: copy your mass_plot code from class, then
#   - name it petiole_plot instead of mass_plot
#   - change y = mass_g to y = petiole_mm
#   - change the y label to "Petiole length (mm)"
# Then print it by typing petiole_plot on its own line.



# YOUR CODE: ggsave() petiole_plot as
# "figures/02_petiole_length.png" - width 6, height 6,
# units "in", dpi 300 (copy the ggsave() from class)



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, the plot must draw, and
# figures/02_petiole_length.png must exist.
# ==========================================================
