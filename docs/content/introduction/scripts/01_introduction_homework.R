# ==========================================================
# Activity 01 - HOMEWORK: a first look at the leaf data in R
# Name:
# Date:
#
# Save as scripts/01_introduction_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# Your first solo R session. You collected leaves from the
# sunny and shady sides of trees. Now you look at the class
# data in R and ask: do shady leaves look heavier?
#
# Do this AFTER Activity 02 - that is where you install R,
# set up your project folder, and see every tool used here.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments (start every line with #).
# 2. The CODE is below the questions, in numbered sections.
#    Each section says which questions it unlocks.
# 3. HELPER CODE is written for you. Just run it.
# 4. Where it says YOUR CODE, type the code yourself. The
#    hint tells you what to type.
#
# Data: data/2026_09_03_data_sci_leaf_area.xlsx
#   (the leaf data from class - one row per leaf, 53 leaves)
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# ---- E1 · Load and plot (4 pts) --------------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 2) From the scatter plot: do leaves with
#      longer petioles tend to be heavier? One sentence.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 2) Just from the plot, which side looks
#      heavier - sunny or shady? One sentence.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- E2 · Predict, then check (3 pts) --------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (BEFORE section 4 - no peeking) From memory of your
#      scatter, describe what a BOXPLOT of mass_g by shade
#      will look like: two rough boxes, where the middles
#      and the spreads fall.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 4) Compare your guess to the real boxplot.
#      Were you right about which side is higher? Which
#      side has more spread? What surprised you?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section 5) Which row number did you pick (1-53)?
#      Write that leaf's shade, mass_g, petiole_mm, and
#      thickness_mm. This is YOUR leaf.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- E3 · Connect it to the science (3 pts) --------------
# Plain language, as if to a friend who has never taken a
# science class.

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. Look at YOUR leaf (QB5) on the boxplot. Is it
#      typical for its side, or unusual? Why?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. Why measure MANY leaves per side instead of one? Use
#      an analogy to something outside science.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. Why might shady leaves need to be larger to survive?
#      (What does a leaf do, and what does it have less of
#      on the shady side?)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries and data [HELPER CODE] ------------------
library(readxl)      # read Excel files
library(tidyverse)   # data wrangling + ggplot2
library(janitor)     # clean_names() tidies column names

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

glimpse(leaf_df)     # one line per column

invisible(NULL)


# ---- 2 Scatter plot [HELPER CODE]  -> QB1, QB2 -----------
# Does petiole length go with leaf mass? Colour by shade.
leaf_scatter_plot <- leaf_df %>%
  ggplot(aes(x = petiole_mm, y = mass_g, color = shade)) +
  geom_point(size = 3, alpha = 0.7) +
  labs(x = "Petiole length (mm)", y = "Leaf mass (g)",
       color = "Shade") +
  theme_minimal()

leaf_scatter_plot

invisible(NULL)


# ---- 3 Save the scatter plot to figures/ -----------------
# YOUR CODE: use ggsave() to save leaf_scatter_plot as
# "figures/01_leaf_scatter.png" at dpi = 300.
# Hint: Activity 02, Part 8 - filename first, then plot =



invisible(NULL)


# ---- 4 Boxplot of mass by shade  -> QB3, QB4 -------------
# Answer QB3 FIRST, then run this.
# YOUR CODE: work it out from the scatter code above.
# Hint:
#   leaf_df %>% ggplot(aes(x = shade, y = mass_g)) +
#     geom_boxplot()



invisible(NULL)


# ---- 5 Pick your own leaf  -> QB5, QB6 -------------------
# YOUR CODE: pick any row number from 1 to 53 and put it
# inside slice(). Example for row 7:
#   leaf_df %>% slice(7)



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom. It must run clean, both plots
# must draw, and figures/01_leaf_scatter.png must exist.
# ==========================================================
